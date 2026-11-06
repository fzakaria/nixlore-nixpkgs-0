From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: umockdev when building in QEMU
Date: Fri, 06 Nov 2026 12:37:07 +0000
Message-ID: <570197.c6684978765@nixpkgs.nixlore.dev>
In-Reply-To: <570197@nixpkgs.nixlore.dev>
References: <570197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570197#issuecomment-6684978765
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh... Building this on a real aarch64-linux machine succeeds, this only seems to fail when emulating aarch64-linux via qemu and binfmt.

I'm not sure what specifically is broken with the valgrind test in this setup.

@martinpitt, does this ring any bell for youi?
