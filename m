From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocq-core: update repo, build coq-core and coqide-server
Date: Fri, 03 Jul 2026 17:38:00 +0000
Message-ID: <537939.c4878378661@nixpkgs.nixlore.dev>
In-Reply-To: <537939@nixpkgs.nixlore.dev>
References: <537939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537939#issuecomment-4878378661
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 537939`
Commit: `9a45892a98f8c6d9baf08c5d02d454ae5c4ad1af`

---
### `x86_64-linux`

  :x: 68 packages failed to build:

- compcert
- coqPackages.CakeMLExtraction
- coqPackages.CertiRocq
- coqPackages.CoLoR
- coqPackages.ConCert
- coqPackages.QuickChick
- coqPackages.TypedExtraction
- coqPackages.TypedExtraction-common
- coqPackages.TypedExtraction-elm
- coqPackages.TypedExtraction-plugin
- coqPackages.TypedExtraction-rust
- coqPackages.VST
- coqPackages.aac-tactics
- coqPackages.autosubst
- coqPackages.ceres
- coqPackages.ceres-bs
- coqPackages.compcert
- coqPackages.coq-hammer
- coqPackages.coq-hammer-tactics
- coqPackages.coq-lsp
- coqPackages.coqeal
- coqPackages.coqprime
- coqPackages.coquelicot
- coqPackages.deriving
- coqPackages.dpdgraph
- coqPackages.equations
- coqPackages.extructures
- coqPackages.fcsl-pcm
- coqPackages.flocq
- coqPackages.fourcolor
- coqPackages.gaia
- coqPackages.graph-theory
- coqPackages.interval
- coqPackages.jasmin
- coqPackages.json
- coqPackages.libvalidsdp
- coqPackages.mathcomp-algebra-tactics
- coqPackages.mathcomp-infotheo
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect)
- coqPackages.mathcomp-tarjan
- coqPackages.mathcomp-word
- coqPackages.mathcomp-zify
- coqPackages.metarocq
- coqPackages.metarocq-common
- coqPackages.metarocq-erasure
- coqPackages.metarocq-erasure-plugin
- coqPackages.metarocq-pcuic
- coqPackages.metarocq-quotation
- coqPackages.metarocq-safechecker
- coqPackages.metarocq-safechecker-plugin
- coqPackages.metarocq-template-pcuic
- coqPackages.metarocq-template-rocq
- coqPackages.metarocq-translations
- coqPackages.metarocq-utils
- coqPackages.mtac2
- coqPackages.multinomials
- coqPackages.odd-order
- coqPackages.parsec
- coqPackages.reglang
- coqPackages.rewriter
- coqPackages.simple-io
- coqPackages.ssprove
- coqPackages.unicoq
- coqPackages.validsdp
- coqPackages.verified-extraction
- coqPackages.vscoq-language-server
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- coqPackages.wasmcert

  :white_check_mark: 45 packages built:

- coq (coqPackages.coq, coq_9_1)
- coq-kernel
- coqPackages.Cheerios
- coqPackages.ExtLib
- coqPackages.ITree
- coqPackages.InfSeqExt
- coqPackages.MenhirLib
- coqPackages.Ordinal
- coqPackages.StructTact
- coqPackages.bignums (rocqPackages.bignums)
- coqPackages.coq-elpi (rocqPackages.rocq-elpi)
- coqPackages.coq-record-update
- coqPackages.coqutil
- coqPackages.hierarchy-builder (rocqPackages.hierarchy-builder)
- coqPackages.iris (rocqPackages.iris)
- coqPackages.mathcomp (rocqPackages.mathcomp)
- coqPackages.mathcomp-algebra (rocqPackages.mathcomp-algebra)
- coqPackages.mathcomp-analysis (rocqPackages.mathcomp-analysis)
- coqPackages.mathcomp-analysis-stdlib (rocqPackages.mathcomp-analysis-stdlib)
- coqPackages.mathcomp-bigenough (rocqPackages.mathcomp-bigenough)
- coqPackages.mathcomp-boot (rocqPackages.mathcomp-boot)
- coqPackages.mathcomp-character (coqPackages.mathcomp-group-representation, rocqPackages.mathcomp-character, rocqPackages.mathcomp-group-representation)
- coqPackages.mathcomp-classical (rocqPackages.mathcomp-classical)
- coqPackages.mathcomp-experimental-reals (rocqPackages.mathcomp-experimental-reals)
- coqPackages.mathcomp-field (rocqPackages.mathcomp-field)
- coqPackages.mathcomp-fingroup (coqPackages.mathcomp-finite-group, rocqPackages.mathcomp-fingroup, rocqPackages.mathcomp-finite-group)
- coqPackages.mathcomp-finmap (rocqPackages.mathcomp-finmap)
- coqPackages.mathcomp-order (rocqPackages.mathcomp-order)
- coqPackages.mathcomp-real-closed (rocqPackages.mathcomp-real-closed)
- coqPackages.mathcomp-reals (rocqPackages.mathcomp-reals)
- coqPackages.mathcomp-reals-stdlib (rocqPackages.mathcomp-reals-stdlib)
- coqPackages.mathcomp-solvable (rocqPackages.mathcomp-solvable)
- coqPackages.paco
- coqPackages.parseque (rocqPackages.parseque)
- coqPackages.stdlib (rocqPackages.stdlib)
- coqPackages.stdpp (rocqPackages.stdpp)
- coq_9_0
- coq_9_2
- rocq-core (rocq-core_9_1, rocqPackages.rocq-core)
- rocq-core_9_0
- rocq-core_9_2
- rocqPackages.micromega-plugin
- rocqPackages.relation-algebra
- rocqPackages.rocqnavi
- satallax

---

coqPackages.CoLoR
<pre>Conflicting ocaml packages detected
findlib: [WARNING] Package coqide-server has multiple definitions in /nix/store/m5s6hlnxicya57j3bz96fcnmjy35fkm5-coq-9.1.1/lib/ocaml/4.14.4/site-lib/coqide-server/META, /nix/store/sr7fh5xl5g46aq8h2nb3nyqgmmh6m6v7-rocq-9.1.1/lib/ocaml/4.14.4/site-lib/coqide-server/META
Set dontDetectOcamlConflicts to true to disable this check.</pre>
