From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 08 Mar 2026 20:52:25 +0000
Message-ID: <497090.rc2902406027@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2901692840@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2901692840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2902406027
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    "MP3LIB=mad"
> +    "VORBISLIB=vorbis"
> +    "SDL_CONFIG=sdl2-config"
> +    "USE_SDL2=1"
> +  ];
> +
> +  makefile = "Makefile";
> +

This is a perfectly logical change, and so I will be merging it.
In the future, if macOS support is ever implemented for this package, a conditional `makefile` flag will have to be declared, alongside quite a lot of other source that would need to be implemented (although the Quakespasm package definition would make this much easier for anyone on macOS who would like to bring this package to their platform).
