From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ludusavi: add rclone dependency
Date: Sat, 02 Aug 2025 17:35:03 +0000
Message-ID: <430220.c3146634050@nixpkgs.nixlore.dev>
In-Reply-To: <430220@nixpkgs.nixlore.dev>
References: <430220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430220#issuecomment-3146634050
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> very minor nit: while we're at it, it might be worth swapping out `rustPlatform.buildRustPackage rec {` to `rustPlatform.buildRustPackage (finalAttrs:` [to have the overriding work](https://github.com/NixOS/nixpkgs/issues/315337#issuecomment-2138814370)

Good point. I've opened #430424 to fix this.
