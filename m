From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedink: add macOS app bundles
Date: Tue, 19 May 2026 20:53:31 +0000
Message-ID: <522055.rc3269556410@nixpkgs.nixlore.dev>
In-Reply-To: <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
References: <522055@nixpkgs.nixlore.dev> <522055.patch.c3472d6674fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522055#discussion_r3269556410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
> @@ -1,111 +1,126 @@
> [...]
>  
> -    src = fetchurl {
> -      url = "mirror://gnu/freedink/freedink-data-${finalAttrs.version}.tar.gz";
> -      hash = "sha256-cV9EdzsFtzqeybYrDhUvPygb4aFRL7qqOGF22pTP+50=";
> -    };
> +  src = fetchgit {
> +    url = "https://git.savannah.gnu.org/git/freedink.git";
> +    rev = "refs/tags/v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
