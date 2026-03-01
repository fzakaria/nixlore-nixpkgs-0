From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pinnacle: init at 0.2.4
Date: Sun, 01 Mar 2026 04:21:31 +0000
Message-ID: <482695.rc2868400376@nixpkgs.nixlore.dev>
In-Reply-To: <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
References: <482695@nixpkgs.nixlore.dev> <482695.patch.6dcb33849f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482695#discussion_r2868400376
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinnacle/package.nix b/pkgs/by-name/pi/pinnacle/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +    }
> +    install -m755 ${pinnacle-src}/resources/pinnacle-session $out/bin/pinnacle-session
> +    mkdir -p $out/share/wayland-sessions
> +    install -m644 ${pinnacle-src}/resources/pinnacle.desktop $out/share/wayland-sessions/pinnacle.desktop
> +    patchShebangs $out/bin/pinnacle-session
> +    mkdir -p $out/share/xdg-desktop-portal
> +    install -m644 ${pinnacle-src}/resources/pinnacle-portals.conf $out/share/xdg-desktop-portal/pinnacle-portals.conf
> +    install -m644 ${pinnacle-src}/resources/pinnacle-portals.conf $out/share/xdg-desktop-portal/pinnacle-uwsm-portals.conf

Please copy relativ from the current directory as otherwise patches do not apply to those files.
