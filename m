From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-shadercross: init at 0-unstable-2025-09-18
Date: Tue, 25 Nov 2025 22:34:21 +0000
Message-ID: <461163.rc2561729129@nixpkgs.nixlore.dev>
In-Reply-To: <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
References: <461163@nixpkgs.nixlore.dev> <461163.patch.6095f1ebd404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461163#discussion_r2561729129
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +
> +  meta = {
> +    description = "Shader translation library";
> +    mainProgram = "shadercross";
> +    homepage = "https://github.com/libsdl-org/SDL_shadercross";
> +    license = lib.licenses.zlib;
> +    maintainers = with lib.maintainers; [ nyxonios ];
> +    teams = [ lib.teams.sdl ];

not sure i fully agree with adopting this, but i guess it is an official SDL thing so its fine.
