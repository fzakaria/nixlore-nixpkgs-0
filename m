From: "poyo86" <poyo86@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxengine-evo: 2.6.4 -> 2.6.5-1
Date: Tue, 06 Jan 2026 16:31:36 +0000
Message-ID: <474169.rc2665522857@nixpkgs.nixlore.dev>
In-Reply-To: <474169.rc2664984389@nixpkgs.nixlore.dev>
References: <474169@nixpkgs.nixlore.dev> <474169.rc2664984389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474169#discussion_r2665522857
X-GitHub-Login: poyo86
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nx/nxengine-evo/package.nix b/pkgs/by-name/nx/nxengine-evo/package.nix
> @@ -51,7 +42,13 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      SDL2_mixer
> +    SDL2_image
>      libpng
> +    libjpeg
> +  ];
> +
> +  cmakeFlags = [
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

Since this is an upstream problem I sought to solve it there: https://github.com/nxengine/nxengine-evo/pull/306
In the meantime I will add the patch from the pull request directly.
