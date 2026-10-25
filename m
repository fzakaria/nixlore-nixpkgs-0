From: "volkland" <volkland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pysim: update; python3Packages.{pyosmocom,smpp-twisted3}: init
Date: Sun, 25 Oct 2026 12:35:37 +0000
Message-ID: <445219.c6397708218@nixpkgs.nixlore.dev>
In-Reply-To: <445219@nixpkgs.nixlore.dev>
References: <445219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445219#issuecomment-6397708218
X-GitHub-Login: volkland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm currently working on creating new patches for pysim, it's mostly this PR with new hashes. My biggest concern is that `cmd2` has some disambiguation to do:

It looks like https://github.com/NixOS/nixpkgs/commit/42d69de83b3a1ca9fbf076ca12d2ad019136af73 by @fabaff and @mweinelt updated `pythonPackages.cmd2` from v3.5.1 to v4.2.1 although PR https://github.com/NixOS/nixpkgs/pull/559362 introduced a new `pythonPackages.cmd2_4` package.

My question now is: Would it make sense to create a new package `pythonPackages.cmd2_3` that can keep track of v3 releases? I'd throw that into my new PR as well.

CC: @teto as the maintainer of the `cmd2` and `cmd2_4` packages.
