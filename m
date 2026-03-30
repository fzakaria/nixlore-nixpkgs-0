From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.riscv64.chromaprint
Date: Mon, 30 Mar 2026 03:30:28 +0000
Message-ID: <462793.c4151919383@nixpkgs.nixlore.dev>
In-Reply-To: <462793@nixpkgs.nixlore.dev>
References: <462793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462793#issuecomment-4151919383
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what fixed this, but it works on `master` now:

```sh
$ nix build .#pkgsCross.riscv64.chromaprint
$ ls result
bin  include  lib
$ file result/lib/libchromaprint.so.1.6.0
result/lib/libchromaprint.so.1.6.0: ELF 64-bit LSB shared object, UCB RISC-V, RVC, double-float ABI, version 1 (SYSV), dynamically linked, not stripped
```
