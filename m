From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wipeout-rewrite: 0-unstable-2026-06-02 -> 0-unstable-2026-08-09
Date: Sun, 16 Aug 2026 16:29:17 +0000
Message-ID: <531556.c5308451730@nixpkgs.nixlore.dev>
In-Reply-To: <531556@nixpkgs.nixlore.dev>
References: <531556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531556#issuecomment-5308451730
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Failed to load gamecontrollerdb.txt
> 
> Can we also add sdl_gamecontrollerdb ([link](https://search.nixos.org/packages?channel=unstable&query=sdl_gamecontrollerdb#show=sdl_gamecontrollerdb)) to silence this? Instructions: https://github.com/phoboslab/wipeout-rewrite#running

Just adding `sdl_gamecontrollerdb` to the derivation won't do much. I'll look into patching the lookup…
