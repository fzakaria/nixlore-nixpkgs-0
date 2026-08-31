From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: move to pkgs/by-name
Date: Mon, 31 Aug 2026 09:47:18 +0000
Message-ID: <522287.c5476622366@nixpkgs.nixlore.dev>
In-Reply-To: <522287@nixpkgs.nixlore.dev>
References: <522287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522287#issuecomment-5476622366
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But this is about moving a package set to `by-name` without the package set itself by a `by-name` structure. I wonder if the bot will even be able to handle that?

Seems to have worked:
- https://github.com/NixOS/nixpkgs/pull/558134 (PR moving libretro cores to `pkgs/by-name`)
- https://github.com/NixOS/nixpkgs/pull/558305 (first PR from `@r-ryantm` with the cores in `pkgs/by-name`)

Next we need to test if `@NixOS/nixpkgs-merge-bot` works.
