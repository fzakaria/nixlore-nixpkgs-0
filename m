From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ioquake3: fix riscv cross-compiation
Date: Wed, 12 Aug 2026 06:07:37 +0000
Message-ID: <550737.c5263012917@nixpkgs.nixlore.dev>
In-Reply-To: <550737@nixpkgs.nixlore.dev>
References: <550737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550737#issuecomment-5263012917
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550737`
Commit: `44df073b86ff38b2c0b7818f7c8baacaab543498`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit

  :x: 5 packages failed to build:

- ioquake3
- quake3arena
- quake3arena-hires
- quake3demo
- quake3demo-hires

---

ioquake3
<pre>DED_CC code/qcommon/cm_trace.c
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2979: build/release-darwin-arm64/ded/sv_snapshot.o] Error 127
DED_CC code/qcommon/cm_test.c
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2979: build/release-darwin-arm64/ded/sv_world.o] Error 127
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2982: build/release-darwin-arm64/ded/cm_load.o] Error 127
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2982: build/release-darwin-arm64/ded/cm_polylib.o] Error 127
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2982: build/release-darwin-arm64/ded/cm_trace.o] Error 127
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2982: build/release-darwin-arm64/ded/cm_patch.o] Error 127
make[2]: gcc-4.0: No such file or directory
make[2]: *** [Makefile:2982: build/release-darwin-arm64/ded/cm_test.o] Error 127
make[2]: Leaving directory &#x27;/nix/var/nix/b/01flmqmq0kzjvihmiggrgws00a/source&#x27;
make[1]: *** [Makefile:1615: targets] Error 2
make[1]: Leaving directory &#x27;/nix/var/nix/b/01flmqmq0kzjvihmiggrgws00a/source&#x27;
make: *** [Makefile:1526: release] Error 2</pre>
