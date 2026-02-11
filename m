From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isle-portable: 0-unstable-2025-11-15 -> 0-unstable-2026-01-31, add wrapper that configures the game
Date: Wed, 11 Feb 2026 00:38:14 +0000
Message-ID: <486810.rc2790953379@nixpkgs.nixlore.dev>
In-Reply-To: <486810.patch.068e97ac5ce0@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev> <486810.patch.068e97ac5ce0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810#discussion_r2790953379
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/unwrapped.nix b/pkgs/by-name/is/isle-portable/unwrapped.nix
> @@ -0,0 +1,120 @@
> [...]
> +  alsa-lib,
> +  sdl3,
> +  iniparser,
> +  libweaver,
> +
> +  # Options
> +  imguiDebug ? false,
> +  addrSan ? false,

```suggestion
```
that's unused
