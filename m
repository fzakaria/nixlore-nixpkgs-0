From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Fri, 05 Jun 2026 21:16:26 +0000
Message-ID: <504873.rc3365432449@nixpkgs.nixlore.dev>
In-Reply-To: <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev> <504873.patch.8a642ae706d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#discussion_r3365432449
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ja/jai-jail/package.nix b/pkgs/by-name/ja/jai-jail/package.nix
> @@ -10,8 +10,8 @@
>  }:
>  
>  gcc15Stdenv.mkDerivation (finalAttrs: {
> -  pname = "jai";
> -  version = "0.2";
> +  pname = "jai-jail";
> +  version = "0.3";

You can’t just bump `version` without updating `hash`—Nix will just keep using the old code that matches `hash`.
