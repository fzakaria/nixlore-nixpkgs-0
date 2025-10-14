From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix missing ogg input, cmake deprecation warning
Date: Tue, 14 Oct 2025 16:23:21 +0000
Message-ID: <451749.rc2429767417@nixpkgs.nixlore.dev>
In-Reply-To: <451749.rc2429512320@nixpkgs.nixlore.dev>
References: <451749@nixpkgs.nixlore.dev> <451749.rc2429512320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451749#discussion_r2429767417
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -49,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
>      (lib.cmakeBool "USE_DEC_XMP" false)
>      (lib.cmakeBool "USE_RESAMP_SOXR" false)
>      (lib.cmakeBool "USE_RESAMP_SRC" false)
> +    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"

We should prefer patches, see also https://github.com/NixOS/nixpkgs/issues/445447#issuecomment-3379658679.
