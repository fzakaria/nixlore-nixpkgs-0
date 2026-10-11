From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mro-unicode: fix version
Date: Sun, 11 Oct 2026 15:03:57 +0000
Message-ID: <567291.rc4242040698@nixpkgs.nixlore.dev>
In-Reply-To: <567291.patch.27edb5c7fc07@nixpkgs.nixlore.dev>
References: <567291@nixpkgs.nixlore.dev> <567291.patch.27edb5c7fc07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567291#discussion_r4242040698
X-GitHub-Login: booxter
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

Any technical reason I'm missing for these two to be bulked with version fix?
