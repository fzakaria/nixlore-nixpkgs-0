From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] cataclysmDDA: Add generic fix-point builder, add bright-nights & the-last-generation, clean-up
Date: Wed, 25 Mar 2026 14:47:51 +0000
Message-ID: <461699.rc2988757985@nixpkgs.nixlore.dev>
In-Reply-To: <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
References: <461699@nixpkgs.nixlore.dev> <461699.patch.ff845382d1fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461699#discussion_r2988757985
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/cataclysm-dda.section.md b/doc/packages/cataclysm-dda.section.md
> @@ -1,100 +1,162 @@
> [...]
> -without tiles), install `cataclysmDDA.stable.curses`. Note: `cataclysm-dda` is
> -an alias to `cataclysmDDA.stable.tiles`.
> -
> -If you like access to a development build of your favorite git revision,
> -override `cataclysm-dda-git` (or `cataclysmDDA.git.curses` if you like the curses
> -build):
> +To install the latest stable release of Cataclysm DDA to your profile, add `cataclysmPackages.dark-days-ahead` to your Nix profile.
> +For the tile build, add `cataclysm.dark-days-ahead.withTiles`.

```suggestion
For the tile build, add `cataclysm-dda` or `cataclysmPackages.dark-days-ahead.withTiles`.
```
