From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Tue, 09 Dec 2025 19:22:40 +0000
Message-ID: <461163.rc2604033521@nixpkgs.nixlore.dev>
In-Reply-To: <461163.rc2593293648@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.rc2593293648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2604033521
X-GitHub-Login: pbsds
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

That would enable builds on darwin. Unless the maintainer is willing to support darwin i think this is fine. It can always be enabled later :)
