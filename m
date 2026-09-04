From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Fri, 04 Sep 2026 20:57:38 +0000
Message-ID: <522055.rc3937838653@nixpkgs.nixlore.dev>
In-Reply-To: <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev> <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#discussion_r3937838653
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -38,11 +35,18 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  src = fetchgit {
> +    url = "https://git.savannah.gnu.org/git/freedink.git";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-D+/Reg0+K9J1WcOpe3xdnIv90Cl0GCmB/2M1XU/3eOg=";
>    };
>  
> +  passthru = {
> +      src = fetchgit {

It is very confusing that this is a dependency
