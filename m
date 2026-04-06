From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [Testing] hdf5_2: init at 2.1.1
Date: Mon, 06 Apr 2026 06:40:12 +0000
Message-ID: <506802.c4190726942@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802#issuecomment-4190726942
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506802`
Commit: [`195b7a3c4742978934ebff3ac5b0d06ff6d9c4ac`](https://github.com/NixOS/nixpkgs/commit/195b7a3c4742978934ebff3ac5b0d06ff6d9c4ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/195b7a3c4742978934ebff3ac5b0d06ff6d9c4ac..pull/506802/head))
Merge: [`c4504d0c6bcd9621816f3ecec75cdc4569093582`](https://github.com/NixOS/nixpkgs/commit/c4504d0c6bcd9621816f3ecec75cdc4569093582)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/24010413409

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- hdf5_2

  :white_check_mark: 5 packages built:

- cdo
- eccodes
- libaec
- python313Packages.eccodes
- python314Packages.eccodes

---

Error logs: `x86_64-darwin`

hdf5_2
<pre>99% tests passed, 1 tests failed out of 2998

Total Test time (real) = 580.10 sec

The following tests did not run:
	361 - H5LS-tstarfile (Disabled)
	362 - H5LS-tqmarkfile (Disabled)
	1150 - H5REPACK-h5copy_extlinks_src-base (Disabled)
	1183 - H5REPACK-textlinkfar-merge (Disabled)
	1184 - H5REPACK-textlinksrc-merge (Disabled)
	1185 - H5REPACK-textlinktar-merge (Disabled)
	1222 - H5REPACK-textlinkfar-mergeprune (Disabled)
	1223 - H5REPACK-textlinksrc-mergeprune (Disabled)
	1224 - H5REPACK-textlinktar-mergeprune (Disabled)
	2316 - H5DUMP-t128bit_float (Disabled)

The following tests FAILED:
	 27 - H5TEST-dt_arith (Failed)
Errors while running CTest
make: *** [Makefile:91: test] Error 8</pre>
