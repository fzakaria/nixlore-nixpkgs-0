From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro: move to pkgs/by-name
Date: Tue, 01 Sep 2026 10:04:45 +0000
Message-ID: <522287.c5492305339@nixpkgs.nixlore.dev>
In-Reply-To: <522287@nixpkgs.nixlore.dev>
References: <522287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522287#issuecomment-5492305339
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Next we need to test if `@NixOS/nixpkgs-merge-bot` works.

If anyone wants to see the result of this hack it is now finally working, thanks [`@jian-lin`](https://github.com/NixOS/nixpkgs/pull/558134#issuecomment-5482618341) for pointing us in the correct place.

I am not sure if I recommend using the same for other package sets though, it kinda works for `libretro` since everyone in the libretro maintains all core packages. It will probably not work for package sets where an individual maintainer wants to maintain just a handful of packages though.
