From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockpit: 355 -> 356
Date: Wed, 18 Feb 2026 22:54:44 +0000
Message-ID: <491692.c3923630432@nixpkgs.nixlore.dev>
In-Reply-To: <491692@nixpkgs.nixlore.dev>
References: <491692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491692#issuecomment-3923630432
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491692 --package cockpit-zfs --package nixosTests.cockpit --package cockpit --package cockpit-files --package cockpit-machines --package cockpit-podman`
Commit: `aa7d11e7b41fcfcbd69f54257d2ff0f735d2e180`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- cockpit-machines

  :white_check_mark: 1 test built:

- nixosTests.cockpit

  :white_check_mark: 4 packages built:

- cockpit
- cockpit-files
- cockpit-podman
- cockpit-zfs

---
### `aarch64-linux`

  :x: 1 package failed to build:

- cockpit-machines

  :white_check_mark: 1 test built:

- nixosTests.cockpit

  :white_check_mark: 4 packages built:

- cockpit
- cockpit-files
- cockpit-podman
- cockpit-zfs

---

Error logs: `x86_64-linux`

cockpit-machines
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/bash
git archive &#x27;a75b73690e6bb5f88f0adf3369db8fbbcfe2775a^{tree}&#x27; --
true &amp;&amp; NODE_ENV= ./build.js
✘ [ERROR] Could not resolve &quot;@xterm/addon-webgl&quot;

    pkg/lib/cockpit-components-terminal.tsx:12:27:
      12 │ import { WebglAddon } from &#x27;@xterm/addon-webgl&#x27;;
         ╵                            ~~~~~~~~~~~~~~~~~~~~

  You can mark the path &quot;@xterm/addon-webgl&quot; as external to exclude it from the bundle, which will remove this error and leave the unresolved path in the bundle.

22:38:24: Build finished in 813 ms
make: *** [Makefile:102: runtime-npm-modules.txt] Error 1</pre>

---

Error logs: `aarch64-linux`

cockpit-machines
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: SHELL=/nix/store/mxq13s0brxw1qdmh2qghdgd2gbk3hpwj-bash-5.3p9/bin/bash
git archive &#x27;a75b73690e6bb5f88f0adf3369db8fbbcfe2775a^{tree}&#x27; --
true &amp;&amp; NODE_ENV= ./build.js
✘ [ERROR] Could not resolve &quot;@xterm/addon-webgl&quot;

    pkg/lib/cockpit-components-terminal.tsx:12:27:
      12 │ import { WebglAddon } from &#x27;@xterm/addon-webgl&#x27;;
         ╵                            ~~~~~~~~~~~~~~~~~~~~

  You can mark the path &quot;@xterm/addon-webgl&quot; as external to exclude it from the bundle, which will remove this error and leave the unresolved path in the bundle.

22:38:43: Build finished in 3356 ms
make: *** [Makefile:102: runtime-npm-modules.txt] Error 1</pre>
