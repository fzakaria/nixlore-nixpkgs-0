From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Tue, 21 Jul 2026 23:55:28 +0000
Message-ID: <541797.c5040268834@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5040268834
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541797`
Commit: `d977bae61244e10dc1ff9ce6d96b6a61cd594109`

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- coqPackages.coqeal (rocqPackages.coqeal)
- coqPackages.multinomials (rocqPackages.multinomials)
- coqPackages.ssprove (rocqPackages.ssprove)
- coqPackages.validsdp (rocqPackages.validsdp)
- why3find

  :white_check_mark: 113 packages built:

- compcert
- coq (coqPackages.coq, coq_9_1, rocqPackages.coq)
- coq-kernel
- coqPackages.CakeMLExtraction (rocqPackages.CakeMLExtraction)
- coqPackages.CertiRocq (rocqPackages.CertiRocq)
- coqPackages.Cheerios (rocqPackages.Cheerios)
- coqPackages.CoLoR (rocqPackages.CoLoR)
- coqPackages.ConCert (rocqPackages.ConCert)
- coqPackages.ExtLib (rocqPackages.ExtLib)
- coqPackages.ITree (rocqPackages.ITree)
- coqPackages.InfSeqExt (rocqPackages.InfSeqExt)
- coqPackages.MenhirLib (rocqPackages.MenhirLib)
- coqPackages.Ordinal (rocqPackages.Ordinal)
- coqPackages.QuickChick (rocqPackages.QuickChick)
- coqPackages.StructTact (rocqPackages.StructTact)
- coqPackages.TypedExtraction (rocqPackages.TypedExtraction)
- coqPackages.TypedExtraction-common (rocqPackages.TypedExtraction-common)
- coqPackages.TypedExtraction-elm (rocqPackages.TypedExtraction-elm)
- coqPackages.TypedExtraction-plugin (rocqPackages.TypedExtraction-plugin)
- coqPackages.TypedExtraction-rust (rocqPackages.TypedExtraction-rust)
- coqPackages.VST (rocqPackages.VST)
- coqPackages.aac-tactics (rocqPackages.aac-tactics)
- coqPackages.autosubst (rocqPackages.autosubst)
- coqPackages.bignums (rocqPackages.bignums)
- coqPackages.ceres (rocqPackages.ceres)
- coqPackages.ceres-bs (rocqPackages.ceres-bs)
- coqPackages.compcert (rocqPackages.compcert)
- coqPackages.coq-elpi (coqPackages.rocq-elpi, rocqPackages.coq-elpi, rocqPackages.rocq-elpi)
- coqPackages.coq-hammer (rocqPackages.coq-hammer)
- coqPackages.coq-hammer-tactics (rocqPackages.coq-hammer-tactics)
- coqPackages.coq-lsp (rocqPackages.coq-lsp)
- coqPackages.coq-record-update (rocqPackages.coq-record-update)
- coqPackages.coqprime (rocqPackages.coqprime)
- coqPackages.coquelicot (rocqPackages.coquelicot)
- coqPackages.coqutil (rocqPackages.coqutil)
- coqPackages.deriving (rocqPackages.deriving)
- coqPackages.dpdgraph (rocqPackages.dpdgraph)
- coqPackages.equations (rocqPackages.equations)
- coqPackages.extructures (rocqPackages.extructures)
- coqPackages.fcsl-pcm (rocqPackages.fcsl-pcm)
- coqPackages.flocq (rocqPackages.flocq)
- coqPackages.fourcolor (rocqPackages.fourcolor)
- coqPackages.gaia (rocqPackages.gaia)
- coqPackages.graph-theory (rocqPackages.graph-theory)
- coqPackages.hierarchy-builder (rocqPackages.hierarchy-builder)
- coqPackages.interval (rocqPackages.interval)
- coqPackages.iris (rocqPackages.iris)
- coqPackages.jasmin (rocqPackages.jasmin)
- coqPackages.json (rocqPackages.json)
- coqPackages.libvalidsdp (rocqPackages.libvalidsdp)
- coqPackages.mathcomp (rocqPackages.mathcomp)
- coqPackages.mathcomp-algebra (rocqPackages.mathcomp-algebra)
- coqPackages.mathcomp-algebra-tactics (rocqPackages.mathcomp-algebra-tactics)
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
- coqPackages.mathcomp-infotheo (rocqPackages.mathcomp-infotheo)
- coqPackages.mathcomp-order (rocqPackages.mathcomp-order)
- coqPackages.mathcomp-real-closed (rocqPackages.mathcomp-real-closed)
- coqPackages.mathcomp-reals (rocqPackages.mathcomp-reals)
- coqPackages.mathcomp-reals-stdlib (rocqPackages.mathcomp-reals-stdlib)
- coqPackages.mathcomp-solvable (rocqPackages.mathcomp-solvable)
- coqPackages.ssreflect (coqPackages.mathcomp-ssreflect, rocqPackages.mathcomp-ssreflect, rocqPackages.ssreflect)
- coqPackages.mathcomp-tarjan (rocqPackages.mathcomp-tarjan)
- coqPackages.mathcomp-word (rocqPackages.mathcomp-word)
- coqPackages.mathcomp-zify (rocqPackages.mathcomp-zify)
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
- coqPackages.micromega-plugin (rocqPackages.micromega-plugin)
- coqPackages.mtac2 (rocqPackages.mtac2)
- coqPackages.odd-order (rocqPackages.odd-order)
- coqPackages.paco (rocqPackages.paco)
- coqPackages.parsec (rocqPackages.parsec)
- coqPackages.parseque (rocqPackages.parseque)
- coqPackages.reglang (rocqPackages.reglang)
- coqPackages.relation-algebra (rocqPackages.relation-algebra)
- coqPackages.rewriter (rocqPackages.rewriter)
- coqPackages.rocqnavi (rocqPackages.rocqnavi)
- coqPackages.simple-io (rocqPackages.simple-io)
- coqPackages.stdlib (rocqPackages.stdlib)
- coqPackages.stdpp (rocqPackages.stdpp)
- coqPackages.unicoq (rocqPackages.unicoq)
- coqPackages.verified-extraction (rocqPackages.verified-extraction)
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- coqPackages.wasmcert (rocqPackages.wasmcert)
- coq_9_0
- coq_9_2
- frama-c
- ivette
- ocamlPackages.frama-c
- ocamlPackages.frama-c-lannotate
- ocamlPackages.frama-c-luncov
- ocamlPackages.lambdapi
- ocamlPackages_latest.lambdapi
- satallax
- why3

---

Error logs: `x86_64-linux`

coqPackages.multinomials
<pre>[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/freeg.v&quot;, line 1164, characters 15-23:
Warning: Notation ringType is deprecated since mathcomp 2.4.0.
Try pzRingType (the potentially-zero counterpart) first, or use nzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/freeg.v&quot;, line 1178, characters 26-34:
Warning: Notation ringType is deprecated since mathcomp 2.4.0.
Try pzRingType (the potentially-zero counterpart) first, or use nzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
ROCQ compile src/mpoly.v
File &quot;./src/mpoly.v&quot;, line 84, characters 0-74:
Error: Required library fingroup matches several files in path (found
/nix/store/4dq4m8icxggbvx3hlsyss2sfa23spbsv-rocq9.1-mathcomp-finite-group-2.5.0/lib/coq/9.1/user-contrib/mathcomp/fingroup/fingroup.vo and
/nix/store/71nah77c2izl686m7i44qfm43g2m6k3r-rocq9.1-mathcomp-fingroup-2.5.0/lib/coq/9.1/user-contrib/mathcomp/fingroup/fingroup.vo).

make[2]: *** [Makefile.coq:814: src/mpoly.vo] Error 1
make[2]: *** [src/mpoly.vo] Deleting file &#x27;src/mpoly.glob&#x27;
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [Makefile.coq:412: all] Error 2
make: *** [Makefile:15: invoke-coqmakefile] Error 2</pre>

coqPackages.ssprove
<pre>@choice_isCountable__to__choice_Choice_isCountable: redundant with
choice.choice_isCountable__to__choice_Choice_isCountable
[redundant-canonical-projection,records,default]
File &quot;./theories/Crypt/jasmin_util.v&quot;, line 102, characters 0-12:
Warning: Ignoring canonical projection to isCountable.pickle by
Choice_isCountable.pickle in
@choice_isCountable__to__choice_Choice_isCountable: redundant with
choice.choice_isCountable__to__choice_Choice_isCountable
[redundant-canonical-projection,records,default]
File &quot;./theories/Crypt/jasmin_util.v&quot;, line 102, characters 0-12:
Warning: Ignoring canonical projection to ceqP by hasDecEq.eqP in
@HB_unnamed_mixin_5: redundant with @eqtype_Equality__to__eqtype_hasDecEq
[redundant-canonical-projection,records,default]
File &quot;./theories/Crypt/jasmin_util.v&quot;, line 102, characters 0-12:
Warning: Ignoring canonical projection to beq by hasDecEq.eq_op in
@HB_unnamed_mixin_5: redundant with @eqtype_Equality__to__eqtype_hasDecEq
[redundant-canonical-projection,records,default]
make[1]: *** [Makefile.coq:412: all] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:2: all] Error 2</pre>

why3find
<pre>+    split [VC for split]
+  File &quot;mergesort.mlw&quot;, line 44, characters 11-20: proof failed
+  Goal Mergesort.mergesort: ✘
+    mergesort [VC for mergesort]
+  Theory mergesort.Mergesort: ✘ (2/5)
   Error: 1 unproved file
   Summary:
   Warning: Goal &quot;merge&quot;: tactic &#x27;split_vc&#x27; shadowed by &#x27;compute_in_goal&#x27;
Done: 99% (938/943, 5 left) (jobs: 5)

Done: 99% (938/943, 5 left, 1 failed) (jobs: 4)

Done: 99% (940/944, 4 left, 1 failed) (jobs: 3)

Done: 99% (942/945, 3 left, 1 failed) (jobs: 2)

Done: 99% (944/946, 2 left, 1 failed) (jobs: 1)

Done: 99% (944/946, 2 left, 1 failed) (jobs: 0)
                                               </pre>
