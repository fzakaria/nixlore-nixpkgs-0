From: "notalltim" <notalltim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.defaultTypeMerge: Fix for functors with no `wrapped` attr
Date: Tue, 05 May 2026 00:30:06 +0000
Message-ID: <476219.c4375619963@nixpkgs.nixlore.dev>
In-Reply-To: <476219@nixpkgs.nixlore.dev>
References: <476219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476219#issuecomment-4375619963
X-GitHub-Login: notalltim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @notalltim while this change can stand on its own, may i still ask what your downstream usage of it looks like? Because i think intended usage might differ, and (hope) not many people are using this function manually rather that through the module system.

I wanted to be able to type merge `dagOf` and ran into this edge LMK if this is a bad pattern https://github.com/nix-community/home-manager/pull/8444
