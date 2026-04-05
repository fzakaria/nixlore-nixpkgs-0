From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] [Testing] hdf5_2: init at 2.1.1
Date: Sun, 05 Apr 2026 04:04:01 +0000
Message-ID: <506802.c4188225536@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802#issuecomment-4188225536
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506802`
Commit: [`625b5389a2741641c06a3b644aff1acf837a0ef4`](https://github.com/NixOS/nixpkgs/commit/625b5389a2741641c06a3b644aff1acf837a0ef4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/625b5389a2741641c06a3b644aff1acf837a0ef4..pull/506802/head))
Merge: [`0f6452921ce9dfe069c6712ae6c08e142954ce87`](https://github.com/NixOS/nixpkgs/commit/0f6452921ce9dfe069c6712ae6c08e142954ce87)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/23993465949

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hdf5_2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hdf5_2

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- hdf5_2

---

Error logs: `x86_64-darwin`

hdf5_2
<pre>99% tests passed, 1 tests failed out of 2998

Total Test time (real) = 519.62 sec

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

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hdf5_2
