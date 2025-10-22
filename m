From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "python3Packages.pytest: don't wrap binaries"
Date: Wed, 22 Oct 2025 06:07:21 +0000
Message-ID: <451506.c3430630941@nixpkgs.nixlore.dev>
In-Reply-To: <451506@nixpkgs.nixlore.dev>
References: <451506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451506#issuecomment-3430630941
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this revert should be applied.
Aside from breaking llvmPackages and staticPackages it also breaks pkgsCross for riscv and maybe more systems.

This seems like a far more important issue. That change broke stuff within nixpkgs, while the `other stuff` that the original change tried to fix seems to be vaguely defined, not tested and not related to a breakage inside nixpkgs as far as I can tell.
