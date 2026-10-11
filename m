From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mro-unicode: fix version
Date: Sun, 11 Oct 2026 18:09:17 +0000
Message-ID: <567291.rc4242637116@nixpkgs.nixlore.dev>
In-Reply-To: <567291.rc4242040698@nixpkgs.nixlore.dev>
References: <567291@nixpkgs.nixlore.dev> <567291.rc4242040698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567291#discussion_r4242637116
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mr/mro-unicode/package.nix b/pkgs/by-name/mr/mro-unicode/package.nix
> @@ -6,7 +6,10 @@
>  
>  stdenvNoCC.mkDerivation {
>    pname = "mro-unicode";
> -  version = "unstable-2013-05-25";
> +  version = "0-unstable-2013-05-31";
> +
> +  strictDeps = true;

No, I can split the commits if you'd prefer it that way.
