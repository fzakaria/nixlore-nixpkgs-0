From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome2.gtksourceview: drop
Date: Wed, 20 May 2026 04:52:29 +0000
Message-ID: <522127.c4494630096@nixpkgs.nixlore.dev>
In-Reply-To: <522127@nixpkgs.nixlore.dev>
References: <522127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522127#issuecomment-4494630096
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522127`
Commit: [`9b2e160be642d57ddb6291caea84e639308cb63e`](https://github.com/NixOS/nixpkgs/commit/9b2e160be642d57ddb6291caea84e639308cb63e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b2e160be642d57ddb6291caea84e639308cb63e..pull/522127/head))
Merge: [`403ff315dfa623cc6bed8a6ad79eb2f05fd85dc2`](https://github.com/NixOS/nixpkgs/commit/403ff315dfa623cc6bed8a6ad79eb2f05fd85dc2)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26138993106

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- coq_8_7
- coq_8_8
- coq_8_9

  :white_check_mark: 12 packages built:

- advi
- glsurf
- heptagon
- liquidsoap
- ocamlPackages.camlimages (ocamlPackages_latest.camlimages)
- ocamlPackages.lablgtk (ocamlPackages_latest.lablgtk)
- ocamlPackages.ocamlgraph_gtk (ocamlPackages_latest.ocamlgraph_gtk)
- ocamlPackages.zelus-gtk (ocamlPackages_latest.zelus-gtk)
- prooftree
- proverifWithGui
- satysfi
- verifast

---

Error logs: `x86_64-linux`

coq_8_7
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zwbmpijj5dr5bw6g9brkjqbc2d8r8adh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.7.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/cxs62k6dcnlwhv2z56nwm89dzwpif96w-coq-8.7.2 -lablgtkdir /nix/store/94mdwb92byyq58hbwcihi3850j96v1p0-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/94mdwb92byyq58hbwcihi3850j96v1p0-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

coq_8_8
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pz159cykfy047q2g9pfqmn14i43iiqmq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.8.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/3fvvify9lj53mfbid6dzpyilp1c8g137-coq-8.8.2 -lablgtkdir /nix/store/94mdwb92byyq58hbwcihi3850j96v1p0-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/94mdwb92byyq58hbwcihi3850j96v1p0-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

coq_8_9
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5a354v1lvzfl14y5yvnfxid51qrdjimg-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.9.1: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/i27rhb3nr65rkrwz36bchkwmav6ggsmn-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/i39dm7c76mgbpzxlqi40l7zx0i7hq88v-coq-8.9.1 -lablgtkdir /nix/store/94mdwb92byyq58hbwcihi3850j96v1p0-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/94mdwb92byyq58hbwcihi3850j96v1p0-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- coq_8_7
- coq_8_8
- coq_8_9
- heptagon

  :white_check_mark: 10 packages built:

- advi
- glsurf
- liquidsoap
- ocamlPackages.camlimages (ocamlPackages_latest.camlimages)
- ocamlPackages.lablgtk (ocamlPackages_latest.lablgtk)
- ocamlPackages.ocamlgraph_gtk (ocamlPackages_latest.ocamlgraph_gtk)
- ocamlPackages.zelus-gtk (ocamlPackages_latest.zelus-gtk)
- prooftree
- proverifWithGui
- satysfi

---

Error logs: `aarch64-linux`

coq_8_7
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zwbmpijj5dr5bw6g9brkjqbc2d8r8adh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.7.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/35f98cknyzrhhg5xvkjwj3wdrsnl059g-coq-8.7.2 -lablgtkdir /nix/store/q51k1hx7g1hgdd74v4n1kipv2pnbfkkr-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/q51k1hx7g1hgdd74v4n1kipv2pnbfkkr-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

coq_8_8
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pz159cykfy047q2g9pfqmn14i43iiqmq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.8.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/n0ma7spqjmpv52blpb5hrlb360k5wczy-coq-8.8.2 -lablgtkdir /nix/store/q51k1hx7g1hgdd74v4n1kipv2pnbfkkr-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/q51k1hx7g1hgdd74v4n1kipv2pnbfkkr-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

coq_8_9
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5a354v1lvzfl14y5yvnfxid51qrdjimg-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.9.1: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/3a7sqxnls1sfbc9v4fkrpbh8gh0z8kra-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/1br1wvmpjz24l4dclb48i76n8d1k43jl-coq-8.9.1 -lablgtkdir /nix/store/q51k1hx7g1hgdd74v4n1kipv2pnbfkkr-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/q51k1hx7g1hgdd74v4n1kipv2pnbfkkr-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- coq_8_7
- coq_8_8
- coq_8_9
- ocamlPackages.zelus-gtk (ocamlPackages_latest.zelus-gtk)
- prooftree

  :white_check_mark: 8 packages built:

- advi
- glsurf
- heptagon
- ocamlPackages.camlimages (ocamlPackages_latest.camlimages)
- ocamlPackages.lablgtk (ocamlPackages_latest.lablgtk)
- ocamlPackages.ocamlgraph_gtk (ocamlPackages_latest.ocamlgraph_gtk)
- proverifWithGui
- satysfi

---

Error logs: `x86_64-darwin`

coq_8_7
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/zwbmpijj5dr5bw6g9brkjqbc2d8r8adh-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.7.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/fpig4xym9zs9x9gjhfry61wz85pj46sj-coq-8.7.2 -lablgtkdir /nix/store/hg4m8y877jafwwnbgkjcbbk00hmjblmg-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/hg4m8y877jafwwnbgkjcbbk00hmjblmg-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

coq_8_8
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/pz159cykfy047q2g9pfqmn14i43iiqmq-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.8.2: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/sqhvnfnlk7433jiz8r3rdqnkas59dpi8-coq-8.8.2 -lablgtkdir /nix/store/hg4m8y877jafwwnbgkjcbbk00hmjblmg-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/hg4m8y877jafwwnbgkjcbbk00hmjblmg-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

coq_8_9
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5a354v1lvzfl14y5yvnfxid51qrdjimg-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
substituteStream() in derivation coq-8.9.1: WARNING: &#x27;--replace&#x27; is deprecated, use --replace-{fail,warn,quiet}. (file &#x27;tools/beautify-archive&#x27;)
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/qfi9nl89732pc3ch1ha7lfxxywb76b6l-bash-5.3p9/bin/sh&quot;
configure flags: -prefix /nix/store/4rpwqck6ywjniis0cwcgkgr8596afhik-coq-8.9.1 -lablgtkdir /nix/store/hg4m8y877jafwwnbgkjcbbk00hmjblmg-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2 -coqide opt
You have OCaml 4.09.1. Good!
You have OCamlfind 1.9.8. Good!
You have Camlp5 7.14. Good!
You have native-code compilation. Good!
You have the Num library installed. Good!
Incomplete LablGtk2 (manually provided): no /nix/store/hg4m8y877jafwwnbgkjcbbk00hmjblmg-ocaml4.09.1-lablgtk-2.18.13/lib/ocaml/4.09.1/site-lib/lablgtk2/gSourceView2.cmi.
Configuration script failed!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- heptagon
- ocamlPackages.zelus-gtk (ocamlPackages_latest.zelus-gtk)
- prooftree

  :white_check_mark: 7 packages built:

- advi
- glsurf
- ocamlPackages.camlimages (ocamlPackages_latest.camlimages)
- ocamlPackages.lablgtk (ocamlPackages_latest.lablgtk)
- ocamlPackages.ocamlgraph_gtk (ocamlPackages_latest.ocamlgraph_gtk)
- proverifWithGui
- satysfi
