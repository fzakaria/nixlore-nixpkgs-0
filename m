From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskell.*: Bootstrap & fix on powerpc64
Date: Thu, 18 Sep 2025 15:11:49 +0000
Message-ID: <439258.c3308037873@nixpkgs.nixlore.dev>
In-Reply-To: <439258@nixpkgs.nixlore.dev>
References: <439258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439258#issuecomment-3308037873
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Though there is the thorny issue of preventing that this bitrots.

I imagine when the LoongArch64 Nixpkgs ppl get to upstreaming their GHC bootstrap (https://github.com/loongson-community/nixpkgs/commit/0d111ea822430116bfcc194c7dd2ac1cfec76c98#diff-a2b07ae125c36f8c33f1328ef2820c3518f5df3d99bfcbc3572742016ba17d42), they will just merge their things into this file. That'll add a little more usage of this.

Until then, for testing purposes, I could add sources for x86_64 & aarch64 Linux if you want?
