From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL_audiolib: fix build on darwin
Date: Sat, 08 Nov 2025 18:29:39 +0000
Message-ID: <459827.rc2507058209@nixpkgs.nixlore.dev>
In-Reply-To: <459827.rc2507057348@nixpkgs.nixlore.dev>
References: <459827@nixpkgs.nixlore.dev> <459827.rc2507057348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459827#discussion_r2507058209
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/SDL_audiolib/package.nix b/pkgs/by-name/sd/SDL_audiolib/package.nix
> @@ -29,10 +30,28 @@ stdenv.mkDerivation (finalAttrs: {
>    buildInputs = [
>      SDL2
>      flac
> +  ]
> +  ++ lib.optionals stdenv.isDarwin [

dup of https://github.com/NixOS/nixpkgs/pull/459827#discussion_r2507055345
