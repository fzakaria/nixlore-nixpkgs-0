From: "glasgow-haskell-omelette" <glasgow-haskell-omelette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-continuwuity: 0.5.0-rc.6 -> 0.5.0-rc.7
Date: Mon, 08 Sep 2025 15:02:20 +0000
Message-ID: <440963.c3266744814@nixpkgs.nixlore.dev>
In-Reply-To: <440963@nixpkgs.nixlore.dev>
References: <440963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440963#issuecomment-3266744814
X-GitHub-Login: glasgow-haskell-omelette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is there a reason to be using the continuwuation fork of RocksDB? this one successfully builds continuwuity in Nix with the nixpkgs `rocksdb`. *granted*, it does use the latest git as opposed to rc7, and it uses crate2nix, so that could somehow be different. Jade did say that the fork just affects the build process, not runtime.

also, minor nitpick: could it be useful to provide an override to switch jemalloc on/off? although, that would require having a separate derivation for the wrapper, wouldn't it. unless we only change the `mainProgram`, which shouldn't require rebuilding, but then it's of limited usefulness as many would use `<...>/bin/conduwuit` anyway.

upd: should've left this as a review. thus, let's pretend this was one.
