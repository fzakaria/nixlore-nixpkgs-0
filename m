From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Merge coq-modules and rocq-modules derivations
Date: Mon, 20 Jul 2026 14:24:46 +0000
Message-ID: <541797.c5023344503@nixpkgs.nixlore.dev>
In-Reply-To: <541797@nixpkgs.nixlore.dev>
References: <541797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541797#issuecomment-5023344503
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 541797`
Commit: `25fed8364c826938a96c5e47da8ed7981cd44d8b`

---
### `x86_64-linux`

  :x: 34 packages failed to build:

- coqPackages.CakeMLExtraction (rocqPackages.CakeMLExtraction)
- coqPackages.CertiRocq (rocqPackages.CertiRocq)
- coqPackages.ConCert (rocqPackages.ConCert)
- coqPackages.TypedExtraction (rocqPackages.TypedExtraction)
- coqPackages.TypedExtraction-common (rocqPackages.TypedExtraction-common)
- coqPackages.TypedExtraction-elm (rocqPackages.TypedExtraction-elm)
- coqPackages.TypedExtraction-plugin (rocqPackages.TypedExtraction-plugin)
- coqPackages.TypedExtraction-rust (rocqPackages.TypedExtraction-rust)
- coqPackages.aac-tactics (rocqPackages.aac-tactics)
- coqPackages.ceres-bs (rocqPackages.ceres-bs)
- coqPackages.coq-hammer (rocqPackages.coq-hammer)
- coqPackages.coq-hammer-tactics (rocqPackages.coq-hammer-tactics)
- coqPackages.coqeal (rocqPackages.coqeal)
- coqPackages.dpdgraph (rocqPackages.dpdgraph)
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
- coqPackages.mtac2 (rocqPackages.mtac2)
- coqPackages.multinomials (rocqPackages.multinomials)
- coqPackages.rewriter (rocqPackages.rewriter)
- coqPackages.ssprove (rocqPackages.ssprove)
- coqPackages.unicoq (rocqPackages.unicoq)
- coqPackages.validsdp (rocqPackages.validsdp)
- coqPackages.verified-extraction (rocqPackages.verified-extraction)

  :white_check_mark: 48 packages built:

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
- coqPackages.autosubst (rocqPackages.autosubst)
- coqPackages.ceres (rocqPackages.ceres)
- coqPackages.compcert (rocqPackages.compcert)
- coqPackages.coq-lsp (rocqPackages.coq-lsp)
- coqPackages.coq-record-update (rocqPackages.coq-record-update)
- coqPackages.coqprime (rocqPackages.coqprime)
- coqPackages.coquelicot (rocqPackages.coquelicot)
- coqPackages.coqutil (rocqPackages.coqutil)
- coqPackages.deriving (rocqPackages.deriving)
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
- coqPackages.odd-order (rocqPackages.odd-order)
- coqPackages.paco (rocqPackages.paco)
- coqPackages.parsec (rocqPackages.parsec)
- coqPackages.reglang (rocqPackages.reglang)
- coqPackages.simple-io (rocqPackages.simple-io)
- coqPackages.vsrocq-language-server (rocqPackages.vsrocq-language-server)
- coqPackages.wasmcert (rocqPackages.wasmcert)
- coq_9_0
- coq_9_2
- satallax

---

Error logs: `x86_64-linux`

coqPackages.aac-tactics
<pre>CAMLDEP src/aac_rewrite.mli
OCAMLLIBDEP src/aac_plugin.mlpack
/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash: line 1: /nix/store/aqsdrnwrvwb9c0dvd0lwsrv45cgx8h4j-rocq9.1-coq-9.1.1/bin///ocamllibdep: No such file or directory
OCAMLLIBDEP src/aac_plugin.mlpack
/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash: line 1: /nix/store/aqsdrnwrvwb9c0dvd0lwsrv45cgx8h4j-rocq9.1-coq-9.1.1/bin/////ocamllibdep: No such file or directory
OCAMLLIBDEP src/aac_plugin.mlpack
/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash: line 1: /nix/store/aqsdrnwrvwb9c0dvd0lwsrv45cgx8h4j-rocq9.1-coq-9.1.1/bin/////ocamllibdep: No such file or directory
ROCQ compile theories/Utils.v
ROCQ compile theories/Constants.v
CAMLOPT -pack -o src/aac_plugin.cmx
CAMLOPT -a -o src/aac_plugin.cmxa
CAMLOPT -shared -o src/aac_plugin.cmxs
ROCQ compile theories/AAC.v
File &quot;./theories/AAC.v&quot;, line 968, characters 32-45:
Error: The reference aac_normalise was not found in the current environment.

make[2]: *** [RocqMakefile:814: theories/AAC.vo] Error 1
make[2]: *** [theories/AAC.vo] Deleting file &#x27;theories/AAC.glob&#x27;
make[1]: *** [RocqMakefile:412: all] Error 2
make: *** [Makefile:10: invoke-rocqmakefile] Error 2</pre>

coqPackages.coq-hammer-tactics
<pre>OCAMLLIBDEP src/tactics/hammer_tactics.mlpack
/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash: line 1: /nix/store/aqsdrnwrvwb9c0dvd0lwsrv45cgx8h4j-rocq9.1-coq-9.1.1/bin/////ocamllibdep: No such file or directory
/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash: line 1: /nix/store/aqsdrnwrvwb9c0dvd0lwsrv45cgx8h4j-rocq9.1-coq-9.1.1/bin/////ocamllibdep: No such file or directory
ROCQ compile theories/Tactics/Reconstr.v
ROCQ compile theories/Tactics/Reflect.v
CAMLOPT -pack -o src/lib/hammer_lib.cmx
CAMLOPT -pack -o src/tactics/hammer_tactics.cmx
CAMLOPT -a -o src/lib/hammer_lib.cmxa
CAMLOPT -a -o src/tactics/hammer_tactics.cmxa
CAMLOPT -shared -o src/lib/hammer_lib.cmxs
CAMLOPT -shared -o src/tactics/hammer_tactics.cmxs
ROCQ compile theories/Tactics/Tactics.v
File &quot;./theories/Tactics/Tactics.v&quot;, line 312, characters 38-44:
Error: The reference isAtom was not found in the current environment.

make[2]: *** [Makefile.coq.tactics:814: theories/Tactics/Tactics.vo] Error 1
make[2]: *** [theories/Tactics/Tactics.vo] Deleting file &#x27;theories/Tactics/Tactics.glob&#x27;
make[1]: *** [Makefile.coq.tactics:412: all] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:13: tactics] Error 2</pre>

coqPackages.dpdgraph
<pre>+ as  -o &#x27;dpd2dot.o&#x27; &#x27;/build/camlasm7a3ac2.s&#x27;
+ gcc -O2 -fno-strict-aliasing -fwrapv -pthread -Wall -Wdeclaration-after-statement -fno-common -fexcess-precision=standard -fno-tree-vrp -ffunction-sections  -Wl,-E  -o &#x27;dpdusage&#x27;  &#x27;-L/nix/store/5hxcsm4fzmnxpih64dmizkpk8adplb6k-ocaml4.14.4-ocamlgraph-2.2.0/lib/ocaml/4.14.4/site-lib/ocamlgraph&#x27; &#x27;-L/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml&#x27;  &#x27;/build/camlstartup8cff87.o&#x27; &#x27;/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml/std_exit.o&#x27; &#x27;dpdusage.o&#x27; &#x27;dpd_lex.o&#x27; &#x27;dpd_parse.o&#x27; &#x27;dpd_dot.o&#x27; &#x27;dpd_compute.o&#x27; &#x27;version.o&#x27; &#x27;/nix/store/5hxcsm4fzmnxpih64dmizkpk8adplb6k-ocaml4.14.4-ocamlgraph-2.2.0/lib/ocaml/4.14.4/site-lib/ocamlgraph/graph.a&#x27; &#x27;/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml/stdlib.a&#x27; &#x27;/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml/libasmrun.a&#x27; -lm
+ as  -o &#x27;/build/camlstartupa097e2.o&#x27; &#x27;/build/camlstartup6a2020.s&#x27;
+ gcc -O2 -fno-strict-aliasing -fwrapv -pthread -Wall -Wdeclaration-after-statement -fno-common -fexcess-precision=standard -fno-tree-vrp -ffunction-sections  -Wl,-E  -o &#x27;dpd2dot&#x27;  &#x27;-L/nix/store/5hxcsm4fzmnxpih64dmizkpk8adplb6k-ocaml4.14.4-ocamlgraph-2.2.0/lib/ocaml/4.14.4/site-lib/ocamlgraph&#x27; &#x27;-L/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml&#x27;  &#x27;/build/camlstartupa097e2.o&#x27; &#x27;/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml/std_exit.o&#x27; &#x27;dpd2dot.o&#x27; &#x27;dpd_lex.o&#x27; &#x27;dpd_parse.o&#x27; &#x27;dpd_dot.o&#x27; &#x27;dpd_compute.o&#x27; &#x27;version.o&#x27; &#x27;/nix/store/5hxcsm4fzmnxpih64dmizkpk8adplb6k-ocaml4.14.4-ocamlgraph-2.2.0/lib/ocaml/4.14.4/site-lib/ocamlgraph/graph.a&#x27; &#x27;/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml/stdlib.a&#x27; &#x27;/nix/store/88ix7qvv3lsfg2nxqpb57msaygfiwn7c-ocaml-4.14.4/lib/ocaml/libasmrun.a&#x27; -lm
make[1]: Leaving directory &#x27;/build/source&#x27;
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j8 SHELL=/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash COQLIBINSTALL=\$\(out\)/lib/coq/9.1/user-contrib COQPLUGININSTALL=\$\(OCAMLFIND_DESTDIR\) COQDOCINSTALL=\$\(out\)/share/coq/9.1/user-contrib BINDIR=\$\(out\)/bin install
make -f Make_coq install
make[1]: Entering directory &#x27;/build/source&#x27;
OCAMLLIBDEP dpdgraph.mllib
/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash: line 1: /nix/store/aqsdrnwrvwb9c0dvd0lwsrv45cgx8h4j-rocq9.1-coq-9.1.1/bin////ocamllibdep: No such file or directory
INSTALL dpdgraph.vo /nix/store/baz2crqqy0nfn07nzlxvgpysh71z2w1v-coq9.1-dpdgraph-1.0+9.1/lib/coq/9.1/user-contrib/dpdgraph/
INSTALL dpdgraph.v /nix/store/baz2crqqy0nfn07nzlxvgpysh71z2w1v-coq9.1-dpdgraph-1.0+9.1/lib/coq/9.1/user-contrib/dpdgraph/
INSTALL dpdgraph.glob /nix/store/baz2crqqy0nfn07nzlxvgpysh71z2w1v-coq9.1-dpdgraph-1.0+9.1/lib/coq/9.1/user-contrib/dpdgraph/
ocamlfind: [WARNING] No such file: /nix/store/baz2crqqy0nfn07nzlxvgpysh71z2w1v-coq9.1-dpdgraph-1.0+9.1/lib/ocaml/4.14.4/site-lib//coq-dpdgraph/META
ocamlfind: graphdepend.cmx: No such file or directory
make[1]: *** [Make_coq:585: install] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:15: install] Error 2</pre>

coqPackages.equations
<pre>Done: 73% (394/535, 141 left, 1 failed) (jobs: 2)

Done: 74% (396/535, 139 left, 1 failed) (jobs: 2)

Done: 74% (398/535, 137 left, 1 failed) (jobs: 2)

Done: 74% (400/535, 135 left, 1 failed) (jobs: 1)

Done: 75% (402/535, 133 left, 1 failed) (jobs: 1)

Done: 75% (404/535, 131 left, 1 failed) (jobs: 1)

Done: 75% (404/535, 131 left, 1 failed) (jobs: 0)

Done: 75% (406/535, 129 left, 1 failed) (jobs: 1)

Done: 76% (408/535, 127 left, 1 failed) (jobs: 1)

Done: 76% (411/535, 124 left, 1 failed) (jobs: 1)
                                                 </pre>

coqPackages.multinomials
<pre>Try comPzRingType (the potentially-zero counterpart) first, or use comNzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/monalg.v&quot;, line 927, characters 31-45:
Warning: Reference multiplicative is deprecated since mathcomp 2.5.0.
use `monoid_morphism` instead
[deprecated-reference-since-mathcomp-2.5.0,deprecated-since-mathcomp-2.5.0,deprecated-reference,deprecated,default]
File &quot;./src/monalg.v&quot;, line 937, characters 29-40:
Warning: Notation comRingType is deprecated since mathcomp 2.4.0.
Try comPzRingType (the potentially-zero counterpart) first, or use comNzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/monalg.v&quot;, line 1028, characters 29-37:
Warning: Notation ringType is deprecated since mathcomp 2.4.0.
Try pzRingType (the potentially-zero counterpart) first, or use nzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
File &quot;./src/monalg.v&quot;, line 1067, characters 29-37:
Warning: Notation ringType is deprecated since mathcomp 2.4.0.
Try pzRingType (the potentially-zero counterpart) first, or use nzRingType instead.
[deprecated-syntactic-definition-since-mathcomp-2.4.0,deprecated-since-mathcomp-2.4.0,deprecated-syntactic-definition,deprecated,default]
make[1]: *** [Makefile.coq:412: all] Error 2
make: *** [Makefile:15: invoke-coqmakefile] Error 2</pre>

coqPackages.rewriter
<pre>While loading initial state:
Warning: Native compiler is disabled, -native-compiler ondemand option
ignored. [native-compiler-disabled,native-compiler,default]
File &quot;./src/Rewriter/Util/plugins/Ltac2Extra.v&quot;, line 8, characters 21-34:
Error: Unregistered primitive &quot;coq-rewriter.ltac2_extra&quot;
&quot;constr_equal_nounivs&quot;

make[1]: *** [Makefile.coq:814: src/Rewriter/Util/plugins/Ltac2Extra.vo] Error 1
make[1]: *** [src/Rewriter/Util/plugins/Ltac2Extra.vo] Deleting file &#x27;src/Rewriter/Util/plugins/Ltac2Extra.glob&#x27;
make[1]: *** Waiting for unfinished jobs....
While loading initial state:
Warning: Native compiler is disabled, -native-compiler ondemand option
ignored. [native-compiler-disabled,native-compiler,default]
While loading initial state:
Warning: Native compiler is disabled, -native-compiler ondemand option
ignored. [native-compiler-disabled,native-compiler,default]
While loading initial state:
Warning: Native compiler is disabled, -native-compiler ondemand option
ignored. [native-compiler-disabled,native-compiler,default]
make: *** [Makefile.coq:412: all] Error 2</pre>

coqPackages.unicoq
<pre>Called from Util.try_finally in file &quot;lib/util.ml&quot;, line 133, characters 16-19
Re-raised at Exninfo.iraise in file &quot;clib/exninfo.ml&quot;, line 81, characters 4-38
Called from Util.try_finally in file &quot;lib/util.ml&quot;, line 137, characters 6-32
Called from Vernac.load_vernac_core.loop in file &quot;toplevel/vernac.ml&quot;, line 127, characters 8-774
Called from Vernac.load_vernac_core in file &quot;toplevel/vernac.ml&quot;, line 150, characters 6-19
Re-raised at Exninfo.iraise in file &quot;clib/exninfo.ml&quot;, line 81, characters 4-38
Called from Vernac.load_vernac in file &quot;toplevel/vernac.ml&quot;, line 227, characters 30-83
Called from Ccompile.compile in file &quot;toplevel/ccompile.ml&quot;, line 68, characters 18-78
Called from Ccompile.compile in file &quot;toplevel/ccompile.ml&quot; (inlined), line 107, characters 2-59
Called from Ccompile.compile_file in file &quot;toplevel/ccompile.ml&quot;, line 116, characters 4-61
Called from Coqc.coqc_main in file &quot;toplevel/coqc.ml&quot;, line 38, characters 2-100
Called from Coqc.coqc_run in file &quot;toplevel/coqc.ml&quot;, line 54, characters 4-36

make[1]: *** [Makefile:814: test-suite/instantiate.vo] Error 1
make[1]: *** [test-suite/instantiate.vo] Deleting file &#x27;test-suite/instantiate.glob&#x27;
make[1]: *** [Makefile:814: test-suite/bug_41.vo] Error 1
make[1]: *** [test-suite/bug_41.vo] Deleting file &#x27;test-suite/bug_41.glob&#x27;
Finished transaction in 0.047 secs (0.023u,0.023s) (successful)
make: *** [Makefile:412: all] Error 2</pre>
