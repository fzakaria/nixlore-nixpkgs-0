From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alienwave: init at 0.4.0
Date: Thu, 08 Jan 2026 08:45:44 +0000
Message-ID: <477951.rc2671447548@nixpkgs.nixlore.dev>
In-Reply-To: <477951.patch.f08118036fec@nixpkgs.nixlore.dev>
References: <477951@nixpkgs.nixlore.dev> <477951.patch.f08118036fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477951#discussion_r2671447548
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alienwave/package.nix b/pkgs/by-name/al/alienwave/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  buildInputs = [ ncurses ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    $CC $CPPFLAGS $CFLAGS \
> +      main.c blit.c aliens.c xzarna.c fire.c shield.c levels.c util.c \

I wonder if it's just `*.c`? If you don't rely too much on unrelated constraints e.g. source code structure, the update will be smoother.
