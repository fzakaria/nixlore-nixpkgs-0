From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] various: remove by-name overrides
Date: Sun, 11 Jan 2026 17:23:29 +0000
Message-ID: <474456.rc2679933520@nixpkgs.nixlore.dev>
In-Reply-To: <474456.rc2679536094@nixpkgs.nixlore.dev>
References: <474456@nixpkgs.nixlore.dev> <474456.rc2679536094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474456#discussion_r2679933520
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -962,13 +962,6 @@ with pkgs;
>  
>    opnplug = adlplug.override { type = "OPN"; };
>  
> -  aegisub = callPackage ../by-name/ae/aegisub/package.nix (
> -    {
> -      luajit = luajit.override { enable52Compat = true; };
> -    }
> -    // (config.aegisub or { })

from wolfgangs commit description:
```
The config option was introduced in
https://github.com/NixOS/nixpkgs/commit/9361acfff13586840a41e16496c28dc27848671d, this should just be done via
overlays today.
```
