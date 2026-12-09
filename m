From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: migrate `fetchgit`-constructed FODs using `fetchTags` or `deepClone` from `postFetch` to `postCheckout` and don't leave `.git`
Date: Wed, 09 Dec 2026 10:11:05 +0000
Message-ID: <598551.c7547588974@nixpkgs.nixlore.dev>
In-Reply-To: <598551@nixpkgs.nixlore.dev>
References: <598551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598551#issuecomment-7547588974
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209101105.E1NUreRx3bu4Ss9kQbi7JAfmfdYFBWEFHfrWoWHinKk@z>

`uradvd.src` since commit 1a5ffd7a5521c3a6e4269caf285748523976a7ff ("uradvd: 0-unstable-2025-08-16 -> r26-1e64364d") is failing `nix build --rebuild` with mismatched output hash.

It still builds at the above revision without `--rebuild` thanks to the binary cache.

Does this occur before?

Cc: @AiyionPrime
