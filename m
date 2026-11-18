From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: build the user manual
Date: Wed, 18 Nov 2026 15:11:17 +0000
Message-ID: <586619.rc4616190900@nixpkgs.nixlore.dev>
In-Reply-To: <586619.patch.93125be653d5@nixpkgs.nixlore.dev>
References: <586619@nixpkgs.nixlore.dev> <586619.patch.93125be653d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586619#discussion_r4616190900
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnome-builder/package.nix b/pkgs/by-name/gn/gnome-builder/package.nix
> @@ -86,6 +77,8 @@ stdenv.mkDerivation (finalAttrs: {
>      ninja
>      pkg-config
>      python3
> +    python3.pkgs.sphinx
> +    python3.pkgs.sphinx-rtd-theme

```suggestion
    (python3.withPackages (ps: [
      ps.sphinx
      ps.sphinx-rtd-theme
    ]))
```
