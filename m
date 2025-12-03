From: "drakon64" <drakon64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cosmic-ext-alternative-startup: init at 0-unstable-2024-11-24; cosmic-ext-extra-sessions: init at 0-unstable-2025-04-02
Date: Wed, 03 Dec 2025 09:17:00 +0000
Message-ID: <467290.rc2584270872@nixpkgs.nixlore.dev>
In-Reply-To: <467290.rc2583132507@nixpkgs.nixlore.dev>
References: <467290@nixpkgs.nixlore.dev> <467290.rc2583132507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467290#discussion_r2584270872
X-GitHub-Login: drakon64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix b/pkgs/by-name/co/cosmic-ext-extra-sessions/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  systemd,
> +  bash,
> +  dbus,
> +  cosmic-session,
> +  niri,
> +
> +  enableNiri ? true,

This won't be an issue when Sway and Miracle are added
