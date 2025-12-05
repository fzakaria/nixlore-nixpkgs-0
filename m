From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Fri, 05 Dec 2025 16:39:03 +0000
Message-ID: <461163.rc2593293648@nixpkgs.nixlore.dev>
In-Reply-To: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2593293648
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +  meta = {
> +    description = "Shader translation library";
> +    mainProgram = "shadercross";
> +    homepage = "https://github.com/libsdl-org/SDL_shadercross";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ nyxonios ];
> +    teams = [ lib.teams.sdl ];
> +    platforms = lib.platforms.linux;

See https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2524194648, this should probably be `all` platforms. Other than that i'd be happy to just merge this tbh, noone else from the sdl team came forward.
