From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Tue, 25 Nov 2025 22:33:54 +0000
Message-ID: <461163.rc2561727744@nixpkgs.nixlore.dev>
In-Reply-To: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2561727744
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  spirv-cross,
> +  directx-shader-compiler,
> +  nix-update-script,
> +  runCommand,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "sdl3-shadercross";

cmake calls this `SDL3_shadercross`, the repo is named `SDL_shadercross`. The `pkgs/README.md` says to not do uppercase and to replace _ with -, and sdl4 will eventually exist. this name is fine imo.
