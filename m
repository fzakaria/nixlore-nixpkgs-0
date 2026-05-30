From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcheck: fix build on darwin
Date: Sat, 30 May 2026 08:30:41 +0000
Message-ID: <525869.c4582277440@nixpkgs.nixlore.dev>
In-Reply-To: <525869@nixpkgs.nixlore.dev>
References: <525869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525869#issuecomment-4582277440
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525869`
Commit: [`b5f21d23bd41fca5bc4a264a515d2018ae3c95c8`](https://github.com/NixOS/nixpkgs/commit/b5f21d23bd41fca5bc4a264a515d2018ae3c95c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5f21d23bd41fca5bc4a264a515d2018ae3c95c8..pull/525869/head))
Merge: [`daac19ba945f62ccf0b7bda19c18b003251286ab`](https://github.com/NixOS/nixpkgs/commit/daac19ba945f62ccf0b7bda19c18b003251286ab)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26679144307

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525869-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5qqp2167vnqkkz4sbqyxmdmc0mgn7jis-sqlcheck-1.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525869-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/aymb5irhd98qj3qmijggai5vj5ym4r02-sqlcheck-1.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlcheck

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqlcheck

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sqlcheck

---

sqlcheck
<pre>[==========] Running 17 tests from 1 test suite.
[----------] Global test environment set-up.
[----------] 17 tests from TestSuite
[ RUN      ] TestSuite.SelectStarTest

0% tests passed, 1 tests failed out of 1

Total Test time (real) =   0.29 sec

The following tests FAILED:
	  1 - TestSuite (ILLEGAL)
Errors while running CTest
make[3]: *** [test/CMakeFiles/check.dir/build.make:70: test/CMakeFiles/check] Error 8
make[3]: Leaving directory &#x27;/nix/build/nix-5962-2919447724/source/build&#x27;
make[2]: *** [CMakeFiles/Makefile2:1439: test/CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-5962-2919447724/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:1446: test/CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-5962-2919447724/source/build&#x27;
make: *** [Makefile:693: check] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- sqlcheck

---

sqlcheck
<pre>[==========] Running 17 tests from 1 test suite.
[----------] Global test environment set-up.
[----------] 17 tests from TestSuite
[ RUN      ] TestSuite.SelectStarTest

0% tests passed, 1 tests failed out of 1

Total Test time (real) =   0.01 sec

The following tests FAILED:
	  1 - TestSuite (SIGTRAP)
Errors while running CTest
make[3]: *** [test/CMakeFiles/check.dir/build.make:70: test/CMakeFiles/check] Error 8
make[3]: Leaving directory &#x27;/nix/build/nix-19399-3501017303/source/build&#x27;
make[2]: *** [CMakeFiles/Makefile2:1439: test/CMakeFiles/check.dir/all] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-19399-3501017303/source/build&#x27;
make[1]: *** [CMakeFiles/Makefile2:1446: test/CMakeFiles/check.dir/rule] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-19399-3501017303/source/build&#x27;
make: *** [Makefile:693: check] Error 2</pre>
