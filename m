From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxengine-evo: 2.6.4 -> 2.6.5-1
Date: Tue, 06 Jan 2026 13:47:39 +0000
Message-ID: <474169.rc2664984389@nixpkgs.nixlore.dev>
In-Reply-To: <474169.patch.81122e9ce285@nixpkgs.nixlore.dev>
References: <474169@nixpkgs.nixlore.dev> <474169.patch.81122e9ce285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474169#discussion_r2664984389
X-GitHub-Login: SuperSandro2000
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

As per the tracking issue, this should be patched instead, so that we notice when we can remove this again.
