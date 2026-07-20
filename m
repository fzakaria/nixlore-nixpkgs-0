From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Mon, 20 Jul 2026 22:35:06 +0000
Message-ID: <541797.c5027928436@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5027928436
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541797`
Commit: `ef85b751fb0b7a9dfe1fa2a12f1116a9dfe5ac50`

---
### `x86_64-linux`

  :x: 27 packages failed to build:

- coqPackages.CakeMLExtraction (rocqPackages.CakeMLExtraction)
- coqPackages.CertiRocq (rocqPackages.CertiRocq)
- coqPackages.ConCert (rocqPackages.ConCert)
- coqPackages.TypedExtraction (rocqPackages.TypedExtraction)
- coqPackages.TypedExtraction-common (rocqPackages.TypedExtraction-common)
- coqPackages.TypedExtraction-elm (rocqPackages.TypedExtraction-elm)
- coqPackages.TypedExtraction-plugin (rocqPackages.TypedExtraction-plugin)
- coqPackages.TypedExtraction-rust (rocqPackages.TypedExtraction-rust)
- coqPackages.ceres-bs (rocqPackages.ceres-bs)
- coqPackages.coqeal (rocqPackages.coqeal)
- coqPackages.equations (rocqPackages.equations)
- coqPackages.metarocq (rocqPackages.metarocq)
- coqPackages.metarocq-common (rocqPackages.metarocq-common)
- coqPackages.metarocq-erasure (rocqPackages.metarocq-erasure)
- coqPackages.metarocq-erasure-plugin (rocqPackages.metarocq-erasure-plugin)
- coqPackages.metarocq-pcuic (rocqPackages.metarocq-pcuic)
- coqPackages.metarocq-quotation (rocqPackages.metarocq-quotation)
- coqPackages.metarocq-safechecker (rocqPackages.metarocq-safechecker)
- coqPackages.metarocq-safechecker-plugin (rocqPackages.metarocq-safechecker-plugin)
- coqPackages.metarocq-template-pcuic (rocqPackages.metarocq-template-pcuic)
- coqPackages.metarocq-template-rocq (rocqPackages.metarocq-template-rocq)
- coqPackages.metarocq-translations (rocqPackages.metarocq-translations)
- coqPackages.metarocq-utils (rocqPackages.metarocq-utils)
- coqPackages.multinomials (rocqPackages.multinomials)
- coqPackages.ssprove (rocqPackages.ssprove)
- coqPackages.validsdp (rocqPackages.validsdp)
- coqPackages.verified-extraction (rocqPackages.verified-extraction)

  :white_check_mark: 55 packages built:

- compcert
- coq (coqPackages.coq, coq_9_1, rocqPackages.coq)
- coq-kernel
- coqPackages.Cheerios (rocqPackages.Cheerios)
- coqPackages.CoLoR (rocqPackages.CoLoR)
- coqPackages.ExtLib (rocqPackages.ExtLib)
- coqPackages.ITree (rocqPackages.ITree)
- coqPackages.InfSeqExt (rocqPackages.InfSeqExt)
- coqPackages.MenhirLib (rocqPackages.MenhirLib)
- coqPackages.Ordinal (rocqPackages.Ordinal)
- coqPackages.QuickChick (rocqPackages.QuickChick)
- coqPackages.StructTact (rocqPackages.StructTact)
- coqPackages.VST (rocqPackages.VST)
- coqPackages.aac-tactics (rocqPackages.aac-tactics)
- coqPackages.autosubst (rocqPackages.autosubst)
- coqPackages.ceres (rocqPackages.ceres)
- coqPackages.compcert (rocqPackages.compcert)
- coqPackages.coq-hammer (rocqPackages.coq-hammer)
- coqPackages.coq-hammer-tactics (rocqPackages.coq-hammer-tactics)
- coqPackages.coq-lsp (rocqPackages.coq-lsp)
- coqPackages.coq-record-update (rocqPackages.coq-record-update)
- coqPackages.coqprime (rocqPackages.coqprime)
- coqPackages.coquelicot (rocqPackages.coquelicot)
- coqPackages.coqutil (rocqPackages.coqutil)
- coqPackages.deriving (rocqPackages.deriving)
- coqPackages.dpdgraph (rocqPackages.dpdgraph)
- coqPackages.extructures (rocqPackages.extructures)
- coqPackages.fcsl-pcm (rocqPackages.fcsl-pcm)
- coqPackages.flocq (rocqPackages.flocq)
- coqPackages.fourcolor (rocqPackages.fourcolor)
- coqPackages.gaia (rocqPackages.gaia)
- coqPackages.graph-theory (rocqPackages.graph-theory)
- coqPackages.interval (rocqPackages.interval)
- coqPackages.jasmin (rocqPackages.jasmin)
- coqPackages.json (rocqPackages.json)
- coqPackages.libvalidsdp (rocqPackages.libvalidsdp)
- coqPackages.mathcomp-algebra-tactics (rocqPackages.mathcomp-algebra-tactics)
- coqPackages.mathcomp-infotheo (rocqPackages.mathcomp-infotheo)
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect, rocqPackages.mathcomp-ssreflect, rocqPackages.ssreflect)
- coqPackages.mathcomp-tarjan (rocqPackages.mathcomp-tarjan)
- coqPackages.mathcomp-word (rocqPackages.mathcomp-word)
- coqPackages.mathcomp-zify (rocqPackages.mathcomp-zify)
- coqPackages.mtac2 (rocqPackages.mtac2)
- coqPackages.odd-order (rocqPackages.odd-order)
- coqPackages.paco (rocqPackages.paco)
- coqPackages.parsec (rocqPackages.parsec)
- coqPackages.reglang (rocqPackages.reglang)
- coqPackages.rewriter (rocqPackages.rewriter)
- coqPackages.simple-io (rocqPackages.simple-io)
- coqPackages.unicoq (rocqPackages.unicoq)
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- coqPackages.wasmcert (rocqPackages.wasmcert)
- coq_9_0
- coq_9_2
- satallax

---

coqPackages.equations
<pre>Done: 73% (394/535, 141 left, 1 failed) (jobs: 2)

Done: 74% (396/535, 139 left, 1 failed) (jobs: 2)

Done: 74% (398/535, 137 left, 1 failed) (jobs: 2)

Done: 74% (400/535, 135 left, 1 failed) (jobs: 1)

Done: 75% (402/535, 133 left, 1 failed) (jobs: 1)

Done: 75% (404/535, 131 left, 1 failed) (jobs: 1)

Done: 75% (406/535, 129 left, 1 failed) (jobs: 1)

Done: 76% (408/535, 127 left, 1 failed) (jobs: 1)

Done: 76% (411/535, 124 left, 1 failed) (jobs: 1)

Done: 77% (412/535, 123 left, 1 failed) (jobs: 0)
                                                 </pre>

coqPackages.multinomials
<pre>Try comPzRingType (the potentially-zero counterpart) first, or use comNzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/monalg.v&quot;, line 1028, characters 29-37:
Warning: Notation ringType is deprecated since mathcomp 2.4.0.
Try pzRingType (the potentially-zero counterpart) first, or use nzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/mpoly.v&quot;, line 84, characters 0-74:
Error: Required library fingroup matches several files in path (found
/nix/store/8zxknpw5ykdfzk5h56lzbiv4yvg3rqdp-rocq9.1-mathcomp-finite-group-2.5.0/lib/coq/9.1/user-contrib/mathcomp/fingroup/fingroup.vo and
/nix/store/855j4m518q14xhwjkd20z1m1ny7ghgk0-rocq9.1-mathcomp-fingroup-2.5.0/lib/coq/9.1/user-contrib/mathcomp/fingroup/fingroup.vo).

make[2]: *** [Makefile.coq:814: src/mpoly.vo] Error 1
make[2]: *** [src/mpoly.vo] Deleting file &#x27;src/mpoly.glob&#x27;
make[2]: *** Waiting for unfinished jobs....
File &quot;./src/monalg.v&quot;, line 1067, characters 29-37:
Warning: Notation ringType is deprecated since mathcomp 2.4.0.
Try pzRingType (the potentially-zero counterpart) first, or use nzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
make[1]: *** [Makefile.coq:412: all] Error 2
make: *** [Makefile:15: invoke-coqmakefile] Error 2</pre>
