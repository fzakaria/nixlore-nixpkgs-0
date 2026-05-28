From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.odoc:_3.1.0_=E2=86=92_3.2.1?=
Date: Thu, 28 May 2026 14:42:31 +0000
Message-ID: <525120.c4565214706@nixpkgs.nixlore.dev>
In-Reply-To: <525120@nixpkgs.nixlore.dev>
References: <525120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525120#issuecomment-4565214706
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525120`
Commit: [`3300636ab312ef7b939bd3b5647ad01a001d4466`](https://github.com/NixOS/nixpkgs/commit/3300636ab312ef7b939bd3b5647ad01a001d4466) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3300636ab312ef7b939bd3b5647ad01a001d4466..pull/525120/head))
Merge: [`3c0dd4eac5f170f978a25175ca026949d119e202`](https://github.com/NixOS/nixpkgs/commit/3c0dd4eac5f170f978a25175ca026949d119e202)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26579640025

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525120-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/2zapg7alaz2ncwf64pbayvf7raglaxnx-coq9.1-wasm-2.2.0 \
  /nix/store/h81ffcgjirfykyzbn23l0fgcqwkxkhhn-ocaml5.4.1-dune-release-2.2.1 \
  /nix/store/wcmbc434y1vn8sqyx25siw1pr0cph4yk-ocaml5.4.1-ocamlformat-mlx-0.28.1.2 \
  /nix/store/4ylbdqak618sqad96yp7id4gcmj81gwj-ocaml5.4.1-ocamlformat-mlx-lib-0.28.1.2 \
  /nix/store/ipjdnxf229z9f3ijyfjccsvhjzxpjbi5-ocaml5.4.1-ocamlmerlin-mlx-0.11 \
  /nix/store/wsdfhwvmsps74ws93nj20b5qyd6mqynh-ocaml5.4.1-odoc-3.2.1 \
  /nix/store/2p5c7dald89sz5bz6zwxq6z1rnfmma8r-ocaml5.4.1-odoc-parser-3.2.1 \
  /nix/store/l00l5kwpq2cvsx5a4mi087i0lcka0i49-ocaml5.4.1-odig-0.1.0 \
  /nix/store/nljr6424cjnzcbwvyvi3zzkddp941kz6-ocaml5.4.1-wasm-2.0.2 \
  /nix/store/x6rsq4g1s9d5kivy370gqv0z3x3gx1g2-wyrd-1.7.4
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- coqPackages.CertiRocq
- coqPackages.wasmcert
- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlmerlin-mlx (ocamlPackages_latest.ocamlmerlin-mlx)
- odig (ocamlPackages.odig)
- ocamlPackages.odoc (ocamlPackages_latest.odoc)
- ocamlPackages.odoc-parser (ocamlPackages_latest.odoc-parser)
- wasm (ocamlPackages.wasm)
- wyrd

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- coqPackages.CertiRocq
- coqPackages.wasmcert
- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlmerlin-mlx (ocamlPackages_latest.ocamlmerlin-mlx)
- odig (ocamlPackages.odig)
- ocamlPackages.odoc (ocamlPackages_latest.odoc)
- ocamlPackages.odoc-parser (ocamlPackages_latest.odoc-parser)
- wasm (ocamlPackages.wasm)
- wyrd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- coqPackages.CertiRocq

  :white_check_mark: 10 packages built:

- coqPackages.wasmcert
- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlmerlin-mlx (ocamlPackages_latest.ocamlmerlin-mlx)
- odig (ocamlPackages.odig)
- ocamlPackages.odoc (ocamlPackages_latest.odoc)
- ocamlPackages.odoc-parser (ocamlPackages_latest.odoc-parser)
- wasm (ocamlPackages.wasm)
- wyrd

---

coqPackages.CertiRocq
<pre>File &quot;./ExtractionVanilla/extraction.v&quot;, line 128, characters 0-8:
Warning: Command &quot;Cd&quot; is deprecated. Use command-line &quot;-output-directory dir&quot;
instead, or, alternatively, for extraction, &quot;Set Extraction Output
Directory&quot;. [change-dir-deprecated,deprecated-since-8.20,deprecated,default]
make[1]: Leaving directory &#x27;/nix/build/nix-6714-1478536138/source/theories&#x27;
make -C libraries
make[1]: Entering directory &#x27;/nix/build/nix-6714-1478536138/source/libraries&#x27;
make[2]: Nothing to be done for &#x27;real-all&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-6714-1478536138/source/libraries&#x27;
make -C theories
make[1]: Entering directory &#x27;/nix/build/nix-6714-1478536138/source/theories&#x27;
make[2]: Nothing to be done for &#x27;real-all&#x27;.
make[1]: Leaving directory &#x27;/nix/build/nix-6714-1478536138/source/theories&#x27;
make -C runtime
make[1]: Entering directory &#x27;/nix/build/nix-6714-1478536138/source/runtime&#x27;
gcc -I /opt/homebrew/include -I . -I `ocamlc -where` -fPIC -O2 -g -c -o gc_stack.o gc_stack.c
sh: line 1: gcc: command not found
make[1]: *** [Makefile:12: gc_stack.o] Error 127
make[1]: Leaving directory &#x27;/nix/build/nix-6714-1478536138/source/runtime&#x27;
make: *** [Makefile:68: runtime] Error 2</pre>
