From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livegrep: init at 0-unstable-2026-01-06
Date: Mon, 20 Apr 2026 15:37:37 +0000
Message-ID: <510423.c4282203553@nixpkgs.nixlore.dev>
In-Reply-To: <510423@nixpkgs.nixlore.dev>
References: <510423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510423#issuecomment-4282203553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 510423`
Commit: `d988e9f250d4a671a9bb5d7cfaa18ba304b329e8`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- anytype
- anytype-heart
- bant
- envoy
- fcitx5-mozc
- fcitx5-mozc-ut
- ibus-engines.mozc
- ibus-engines.mozc-ut
- mozc
- mozc-ut
- perf_data_converter
- pomerium
- protoc-gen-js
- verible
- veridian
- xla

  :white_check_mark: 23 packages built:

- livegrep
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist

---

Error logs: `x86_64-linux`

bant
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/756n0mc4bjz2a52haagxszk3c7pprqbi-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
patching script interpreter paths in scripts/create-workspace-status.sh
scripts/create-workspace-status.sh: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/sh&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
ERROR: --registry file:///nix/store/5kj5frfyiv9f2g6bx023lb6gqaikk3qf-source :: Unrecognized option: --registry file:///nix/store/5kj5frfyiv9f2g6bx023lb6gqaikk3qf-source</pre>

ibus-engines.mozc
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;qtPreHook&quot; }
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/fkzhdzfm95iiqasgcjaapsv0lvci4838-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/breakpad/autotools/config.sub
Updating Autotools / GNU config script to a newer upstream version: ./src/third_party/breakpad/autotools/config.guess
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
fixing libtool script ./third_party/breakpad/autotools/ltmain.sh
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
ERROR: --config oss_linux --compilation_mode opt :: Unrecognized option: --config oss_linux --compilation_mode opt</pre>

perf_data_converter
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/bbqyagjx18bk71341mr1am9cw04ybz4p-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
ERROR: --registry file:///nix/store/5kj5frfyiv9f2g6bx023lb6gqaikk3qf-source :: Unrecognized option: --registry file:///nix/store/5kj5frfyiv9f2g6bx023lb6gqaikk3qf-source</pre>

protoc-gen-js
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
Computing main repo mapping:
Computing main repo mapping:
Loading:
Loading: 0 packages loaded
ERROR: Skipping &#x27;&#x27;: invalid target name &#x27;&#x27;: empty target name
ERROR: invalid target name &#x27;&#x27;: empty target name
INFO: Elapsed time: 6.540s
INFO: 0 processes.
ERROR: Build did NOT complete successfully
</pre>

verible
<pre>verible/verilog/tools/syntax/export_json_examples/print_tree.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3&quot;
verible/verilog/tools/syntax/export_json_examples/verible_verilog_syntax_test.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3&quot;
verible/verilog/tools/syntax/export_json_examples/print_modules.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3&quot;
verible/verilog/tools/obfuscator/obfuscate_test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
verible/verilog/tools/project/project_tool_test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
verible/verilog/tools/ls/verible-verilog-ls_test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
verible/verilog/tools/kythe/verilog_kythe_extractor_test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
verible/verilog/tools/kythe/verification_test.sh: interpreter directive changed from &quot;#!/usr/bin/env bash&quot; to &quot;/nix/store/v8sa6r6q037ihghxfbwzjj4p59v2x0pv-bash-5.3p9/bin/bash&quot;
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
Computing main repo mapping:
ERROR: Error computing the main repository mapping: Error accessing registry https://bcr.bazel.build/: Failed to fetch registry file https://bcr.bazel.build/modules/protobuf/31.0-rc2/MODULE.bazel: Unknown host: bcr.bazel.build
</pre>
