From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Fri, 06 Mar 2026 20:40:46 +0000
Message-ID: <496960.c4014018524@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4014018524
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496960`
Commit: [`e33a4dad74a154d4960b75cb78aeb4454e86bdfb`](https://github.com/NixOS/nixpkgs/commit/e33a4dad74a154d4960b75cb78aeb4454e86bdfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e33a4dad74a154d4960b75cb78aeb4454e86bdfb..pull/496960/head))
Merge: [`74ee25f284d4a01b5815e1f3aa4bd52b012690e7`](https://github.com/NixOS/nixpkgs/commit/74ee25f284d4a01b5815e1f3aa4bd52b012690e7)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/22780146248

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nim_lk

  :white_check_mark: 31 packages built:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nixpkgs-manual
- nph
- nrpl
- promexplorer
- snekim
- swaycwd
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---

Error logs: `x86_64-linux`

nim_lk
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1d05z555d2pw428v9wyr3rb3sd81crg1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
nim.cfg &lt;&lt; /nix/store/6q9ajjmf7dg8jh5rblwp7faf0nlk9r66-nim.cfg
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Hint: used config file &#x27;/nix/store/229sjpcqklh1ibafkwzi0dckb8qqxmwx-x86_64-unknown-linux-gnu-nim-wrapper-2.2.8/etc/nim/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/nix/store/229sjpcqklh1ibafkwzi0dckb8qqxmwx-x86_64-unknown-linux-gnu-nim-wrapper-2.2.8/etc/nim/config.nims&#x27; [Conf]
Hint: used config file &#x27;/build/source/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/build/source/src/nim_lk.nim.cfg&#x27; [Conf]
.........................................................................................................................................................................................
/nix/store/273al4cg9hi27qy1qga3i5y2281g8ry0-source/src/nimblepkg/options.nim(270, 16) Warning: Couldn&#x27;t determine GIT hash: /bin/sh: git: not found [User]
........................
/build/source/src/nim_lk.nim(570, 21) Error: &#x27;isNil&#x27; is invalid for &#x27;string&#x27;; usage of &#x27;isNil&#x27; is an {.error.} defined at /nix/store/d89s8sy4xdi65pkj5n3a4pnx1x1hbknr-nim-unwrapped-2.2.8/nim/lib/system/comparisons.nim(43, 3)</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nim_lk

  :white_check_mark: 31 packages built:

- auto-editor
- balls
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- mosdepth
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nimble
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nixpkgs-manual
- nph
- nrpl
- promexplorer
- snekim
- swaycwd
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native
- ttop

---

Error logs: `aarch64-linux`

nim_lk
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1d05z555d2pw428v9wyr3rb3sd81crg1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
nim.cfg &lt;&lt; /nix/store/1i1bg28wx93c63g79cjr5xhmqwkcxzr9-nim.cfg
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Hint: used config file &#x27;/nix/store/wykyziym4avmg1m8p5hv4dkjg49awfg0-aarch64-unknown-linux-gnu-nim-wrapper-2.2.8/etc/nim/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/nix/store/wykyziym4avmg1m8p5hv4dkjg49awfg0-aarch64-unknown-linux-gnu-nim-wrapper-2.2.8/etc/nim/config.nims&#x27; [Conf]
Hint: used config file &#x27;/build/source/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/build/source/src/nim_lk.nim.cfg&#x27; [Conf]
.........................................................................................................................................................................................
/nix/store/273al4cg9hi27qy1qga3i5y2281g8ry0-source/src/nimblepkg/options.nim(270, 16) Warning: Couldn&#x27;t determine GIT hash: /bin/sh: git: not found [User]
........................
/build/source/src/nim_lk.nim(570, 21) Error: &#x27;isNil&#x27; is invalid for &#x27;string&#x27;; usage of &#x27;isNil&#x27; is an {.error.} defined at /nix/store/zimx2xdlmv8p93d026piv1zy3yqh1lh8-nim-unwrapped-2.2.8/nim/lib/system/comparisons.nim(43, 3)</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 23 packages failed to build:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim_builder
- nim_lk
- nimble
- nimlangserver
- nimlsp
- nitter
- nph
- nrpl
- promexplorer
- snekim
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim
- tridactyl-native

  :white_check_mark: 2 packages built:

- nim-unwrapped
- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- nim_lk
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 20 packages built:

- auto-editor
- base45
- c2nim
- chawan
- emocli
- hottext
- min
- nim
- nim-atlas
- nim-unwrapped
- nim_builder
- nimble
- nimlangserver
- nimlsp
- nitter
- nixpkgs-manual
- nph
- promexplorer
- snekim
- tridactyl-native

---

Error logs: `aarch64-darwin`

nim_lk
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/1d05z555d2pw428v9wyr3rb3sd81crg1-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
nim.cfg &lt;&lt; /nix/store/23b0rfsflip8nv6a74mrhh4cibznaahb-nim.cfg
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Hint: used config file &#x27;/nix/store/whikvvcq9lh68mq00agfyd05r1iq1jwa-nim-unwrapped-2.2.8/nim/config/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/nix/store/whikvvcq9lh68mq00agfyd05r1iq1jwa-nim-unwrapped-2.2.8/nim/config/config.nims&#x27; [Conf]
Hint: used config file &#x27;/nix/build/nix-5582-3629060678/source/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/nix/build/nix-5582-3629060678/source/src/nim_lk.nim.cfg&#x27; [Conf]
.........................................................................................................................................................................................
/nix/store/273al4cg9hi27qy1qga3i5y2281g8ry0-source/src/nimblepkg/options.nim(270, 16) Warning: Couldn&#x27;t determine GIT hash: /bin/sh: git: command not found [User]
........................
/nix/build/nix-5582-3629060678/source/src/nim_lk.nim(570, 21) Error: &#x27;isNil&#x27; is invalid for &#x27;string&#x27;; usage of &#x27;isNil&#x27; is an {.error.} defined at /nix/store/whikvvcq9lh68mq00agfyd05r1iq1jwa-nim-unwrapped-2.2.8/nim/lib/system/comparisons.nim(43, 3)</pre>
