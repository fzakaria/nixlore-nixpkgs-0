From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxmt: init at 0.80
Date: Mon, 11 May 2026 23:53:35 +0000
Message-ID: <519111.c4426103635@nixpkgs.nixlore.dev>
In-Reply-To: <519111@nixpkgs.nixlore.dev>
References: <519111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519111#issuecomment-4426103635
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested on Crossover wine initially but I did a build on Wine 11.0 and it seemed to work just fine—I think the DXMT wiki might be out of date because the linked [header](https://github.com/3Shain/dxmt/blob/v0.41/include/winemacdrv.h) doesn't seem to exist anymore.

> Dropping x86_64-darwin support also means dropping support for Rosetta 2 on aarch64-darwin.

Right, and I know that Rosetta2 has also been deprecated by Apple, but currently there is no viable alternative to play many games on an Apple Silicon device running macOS.
Normally I would be hesitant to add a package to a system that is about to be deprecated, but I believe this will continue to provide value for several years at least.
