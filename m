From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owi: 0.2-unstable-2025-07-08 -> 0.2-unstable-2025-07-11
Date: Thu, 17 Jul 2025 12:15:23 +0000
Message-ID: <426065.c3083842948@nixpkgs.nixlore.dev>
In-Reply-To: <426065@nixpkgs.nixlore.dev>
References: <426065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426065#issuecomment-3083842948
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426065`

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/16343661336

---
### `x86_64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- owi

---
### `aarch64-linux` (sandbox = true)

  :white_check_mark: 1 package built:

- owi

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- owi

---

Error logs: `x86_64-darwin`

owi
<pre>ld: warning: /nix/store/57r9ifgb0vkj3fk3ps0kddm7sy5z9lj9-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'fail_nat.n.o' is neither ET_REL nor LLVM bitcode
ld: warning: /nix/store/57r9ifgb0vkj3fk3ps0kddm7sy5z9lj9-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'frame_descriptors.n.o' is neither ET_REL nor LLVM bitcode
ld: warning: /nix/store/57r9ifgb0vkj3fk3ps0kddm7sy5z9lj9-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'startup_nat.n.o' is neither ET_REL nor LLVM bitcode
ld: warning: /nix/store/57r9ifgb0vkj3fk3ps0kddm7sy5z9lj9-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'signals_nat.n.o' is neither ET_REL nor LLVM bitcode
ld: warning: /nix/store/57r9ifgb0vkj3fk3ps0kddm7sy5z9lj9-ocaml-5.2.1/lib/ocaml/libasmrun.a: archive member 'amd64.o' is neither ET_REL nor LLVM bitcode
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
Done: 26% (575/2138, 1563 left, 2 failed) (jobs: 1)
                                                   </pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- owi
