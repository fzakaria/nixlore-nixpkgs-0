From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] isle-portable: 0-unstable-2025-11-15 -> 0-unstable-2026-01-31, add wrapper that configures the game
Date: Wed, 11 Feb 2026 00:39:35 +0000
Message-ID: <486810.rc2790956035@nixpkgs.nixlore.dev>
In-Reply-To: <486810.patch.3995b801daf6@nixpkgs.nixlore.dev>
References: <486810@nixpkgs.nixlore.dev> <486810.patch.3995b801daf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486810#discussion_r2790956035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
> @@ -1,110 +1,106 @@
> [...]
> +  makeBinaryWrapper,
> +  symlinkJoin,
> +  isle-portable-unwrapped ? callPackage ./unwrapped.nix { },
> +  _7zz,
> +  # Default Isle config
> +  iniConfig ? {
> +    isle = {
> +      diskpath = null;

That is not very ergonomic to override 😅
