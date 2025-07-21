From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.processor: fix darwin build by updating
Date: Mon, 21 Jul 2025 03:17:11 +0000
Message-ID: <427038.c3095102025@nixpkgs.nixlore.dev>
In-Reply-To: <427038@nixpkgs.nixlore.dev>
References: <427038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427038#issuecomment-3095102025
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427038`
Commit: `1920e6c40417f0c6a002d88b475a369751d75563`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- owi

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- owi

---

Error logs: `aarch64-darwin`

owi
<pre>ld: warning: /nix/store/3amdb8qs1z0xshfaijfq3ggb0081v3vn-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'startup_nat.n.o' is neither ET_REL nor LLVM bitcode
ld: warning: /nix/store/3amdb8qs1z0xshfaijfq3ggb0081v3vn-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'signals_nat.n.o' is neither ET_REL nor LLVM bitcode
ld: warning: /nix/store/3amdb8qs1z0xshfaijfq3ggb0081v3vn-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'arm64.o' is neither ET_REL nor LLVM bitcode
ld: error: unable to find library -lpthread
ld: error: unable to find library -lSystem
clang: error: linker command failed with exit code 1 (use -v to see invocation)
File "caml_startup", line 1:
Error: Error during linking (exit code 1)
-> required by _build/default/.ppx/6c6fd9e18b06fcb8edd0b30764292ddb/ppx.exe
-> required by _build/default/src/Share.pp.ml
-> required by _build/default/src/.owi.objs/native/owi__Share.cmx
-> required by _build/default/src/owi.cmxa
-> required by _build/default/src/bin/owi.exe
-> required by _build/install/default/bin/owi
-> required by _build/default/owi.install
-> required by alias install
Done: 26% (573/2138, 1565 left) (jobs: 4)

Done: 26% (573/2138, 1565 left, 3 failed) (jobs: 1)
                                                   </pre>
