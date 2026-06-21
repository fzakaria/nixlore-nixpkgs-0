From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sioyek: 2.0.0-unstable-2026-06-06 -> 2.0.0-unstable-2026-06-13
Date: Sun, 21 Jun 2026 00:35:48 +0000
Message-ID: <531634.c4760438659@nixpkgs.nixlore.dev>
In-Reply-To: <531634@nixpkgs.nixlore.dev>
References: <531634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531634#issuecomment-4760438659
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm (obviously) not a maintainer of this package, but my two cents is that it might not hurt to reorganize the commits so that one commit modifies `maintainer-list.nix` and is followed by another one that modifies `sioyek/package.nix`.  This is the commit convention mentioned in [`maintainers/README.md`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#how-to-become-a-maintainer) and is nice if, for instance, Sioyek needs to be rolled back, so that your entry in `maintainer-list.nix` doesn't accidentally get removed in the process.
