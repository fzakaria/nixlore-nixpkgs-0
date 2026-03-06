From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Fri, 06 Mar 2026 12:26:47 +0000
Message-ID: <496960.c4011461765@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4011461765
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496960`
Commit: [`1c3aa5ee1a3856fc1c194939c7dbc835d9366f02`](https://github.com/NixOS/nixpkgs/commit/1c3aa5ee1a3856fc1c194939c7dbc835d9366f02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c3aa5ee1a3856fc1c194939c7dbc835d9366f02..pull/496960/head))
Merge: [`a5192a248590d8cee06b2fc12be09df8a3a9738e`](https://github.com/NixOS/nixpkgs/commit/a5192a248590d8cee06b2fc12be09df8a3a9738e)

Logs: https://github.com/Eveeifyeve/nixpkgs-review-gha/actions/runs/22762322695

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- balls
- mosdepth
- nim_lk
- nimble
- nrpl

  :white_check_mark: 27 packages built:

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
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nixpkgs-manual
- nph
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

balls
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rkvk6r1gm8ddsyqb3plq5rn273ldsrsy-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --path:&quot;/nix/store/zjgvbd2l57kn33qnngr17qdqsinwqhzl-source/&quot; --path:&quot;/nix/store/sh8prqisw6dmi91hbi7c4x934vvgy46p-source/src&quot; --path:&quot;/nix/store/z211zbzrd1808rpr5j8lgfzc7rqwqpbr-source/&quot; --path:&quot;/nix/store/xpn694ibgipj8xak3j4bky6b3k0vp7hh-source/src&quot; --path:&quot;/nix/store/fclb7r25h7ldq4k8lrc9mc614nihyhp7-source/&quot; --path:&quot;/nix/store/y6w1gzbf6i691z35rbn6kzrmf1n5bmdc-source/src&quot; --path:&quot;/nix/store/1mcck56sr1h1sf8gv87m761x6f3d1k0l-source/src&quot; --path:&quot;/nix/store/16fm03dql3pplz3ip40k0nbxw1gc0880-source/src&quot; --path:&quot;/nix/store/c4c1bbxd29gmjj543wma2sbya5wvw5yg-source/src&quot; --parallelBuild:4 --outdir:/nix/store/cpcxlg1wapm8s8dgnbh4xxxhw3f9nll4-balls-5.4.0/bin balls
/bin/sh: nim: not found
build phase failed</pre>

mosdepth
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8772nmrslpiy3nxa76fj47h1mslqfn4h-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --path:&quot;/nix/store/gc6hspl4p050mrlm3v3gj6pw87rp3awj-source/src&quot; --path:&quot;/nix/store/qdmip0p56pd5ivalp3waaqjkc1xvzaxn-source/src&quot; --path:&quot;/nix/store/k19hyryn922gy9f9xmdrj6i80p1npgk0-source/src&quot; --path:&quot;/nix/store/vfs4ysdw2kvyp18jwpbvb9wfh1ajz0a9-source/src&quot; --path:&quot;/nix/store/wpilzdf8vdwp7w129yrl821p9qvl3ky3-source/src&quot; --passC:&quot;-Wno-incompatible-pointer-types&quot; --parallelBuild:4 --outdir:/nix/store/8vpzbyqp0lih8rh920pfq2iqmlhxqmcm-mosdepth-0.3.12/bin mosdepth
/bin/sh: nim: not found
build phase failed</pre>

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

nimble
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dxb9vpx2av64j5llj0bv92rb2drzi12s-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --define:git_revision_override=v0.20.1 --parallelBuild:4 --outdir:/nix/store/krxikb4k2ri6vqzm6g1ymlcgkxrsz7r0-nimble-0.20.1/bin src/nimble
/bin/sh: nim: not found
build phase failed</pre>

nrpl
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/as150ibh2zhcwg0panhkh55r60x3ipnv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/jfyh8030dkzryr0h5cakcljlsaln5kpk-update_for_new_nim.patch
patching file nrpl.nim
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile  --parallelBuild:4 --outdir:/nix/store/1irp25nkxy210qar4y1zni1h2hjg0gqr-nrpl-20150522/bin nrpl
/bin/sh: nim: not found
build phase failed</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 5 packages failed to build:

- balls
- mosdepth
- nim_lk
- nimble
- nrpl

  :white_check_mark: 27 packages built:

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
- nimdow
- nimlangserver
- nimlsp
- nimmm
- nitch
- nitter
- nixpkgs-manual
- nph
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

balls
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rkvk6r1gm8ddsyqb3plq5rn273ldsrsy-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --path:&quot;/nix/store/zjgvbd2l57kn33qnngr17qdqsinwqhzl-source/&quot; --path:&quot;/nix/store/sh8prqisw6dmi91hbi7c4x934vvgy46p-source/src&quot; --path:&quot;/nix/store/z211zbzrd1808rpr5j8lgfzc7rqwqpbr-source/&quot; --path:&quot;/nix/store/xpn694ibgipj8xak3j4bky6b3k0vp7hh-source/src&quot; --path:&quot;/nix/store/fclb7r25h7ldq4k8lrc9mc614nihyhp7-source/&quot; --path:&quot;/nix/store/y6w1gzbf6i691z35rbn6kzrmf1n5bmdc-source/src&quot; --path:&quot;/nix/store/1mcck56sr1h1sf8gv87m761x6f3d1k0l-source/src&quot; --path:&quot;/nix/store/16fm03dql3pplz3ip40k0nbxw1gc0880-source/src&quot; --path:&quot;/nix/store/c4c1bbxd29gmjj543wma2sbya5wvw5yg-source/src&quot; --parallelBuild:4 --outdir:/nix/store/05spil42zqm0mhmrpvgm3x37fp172vqk-balls-5.4.0/bin balls
/bin/sh: nim: not found
build phase failed</pre>

mosdepth
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/8772nmrslpiy3nxa76fj47h1mslqfn4h-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --path:&quot;/nix/store/gc6hspl4p050mrlm3v3gj6pw87rp3awj-source/src&quot; --path:&quot;/nix/store/qdmip0p56pd5ivalp3waaqjkc1xvzaxn-source/src&quot; --path:&quot;/nix/store/k19hyryn922gy9f9xmdrj6i80p1npgk0-source/src&quot; --path:&quot;/nix/store/vfs4ysdw2kvyp18jwpbvb9wfh1ajz0a9-source/src&quot; --path:&quot;/nix/store/wpilzdf8vdwp7w129yrl821p9qvl3ky3-source/src&quot; --passC:&quot;-Wno-incompatible-pointer-types&quot; --parallelBuild:4 --outdir:/nix/store/mkdm0fzagbqdq0lacnkn78z9fzpn483q-mosdepth-0.3.12/bin mosdepth
/bin/sh: nim: not found
build phase failed</pre>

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

nimble
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dxb9vpx2av64j5llj0bv92rb2drzi12s-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --define:git_revision_override=v0.20.1 --parallelBuild:4 --outdir:/nix/store/44p8k1j9f6lrsp21d7zjhyh8lv4s019v-nimble-0.20.1/bin src/nimble
/bin/sh: nim: not found
build phase failed</pre>

nrpl
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/as150ibh2zhcwg0panhkh55r60x3ipnv-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/jfyh8030dkzryr0h5cakcljlsaln5kpk-update_for_new_nim.patch
patching file nrpl.nim
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile  --parallelBuild:4 --outdir:/nix/store/i0wbdpfmq3d7zcapx8k5pj09f0y33h79-nrpl-20150522/bin nrpl
/bin/sh: nim: not found
build phase failed</pre>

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

  :x: 5 packages failed to build:

- nim_lk
- nimble
- tests.writers.bin.nim
- tests.writers.simple.nim
- tests.writers.wrapping.nim

  :white_check_mark: 19 packages built:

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
Hint: used config file &#x27;/nix/build/nix-4271-225875374/source/nim.cfg&#x27; [Conf]
Hint: used config file &#x27;/nix/build/nix-4271-225875374/source/src/nim_lk.nim.cfg&#x27; [Conf]
.........................................................................................................................................................................................
/nix/store/273al4cg9hi27qy1qga3i5y2281g8ry0-source/src/nimblepkg/options.nim(270, 16) Warning: Couldn&#x27;t determine GIT hash: /bin/sh: git: command not found [User]
........................
/nix/build/nix-4271-225875374/source/src/nim_lk.nim(570, 21) Error: &#x27;isNil&#x27; is invalid for &#x27;string&#x27;; usage of &#x27;isNil&#x27; is an {.error.} defined at /nix/store/whikvvcq9lh68mq00agfyd05r1iq1jwa-nim-unwrapped-2.2.8/nim/lib/system/comparisons.nim(43, 3)</pre>

nimble
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/dxb9vpx2av64j5llj0bv92rb2drzi12s-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
generating config.nims
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build job 0: nim compile --define:git_revision_override=v0.20.1 --parallelBuild:3 --outdir:/nix/store/0mypby77ifzr4vwqsmz48vhhck21vhdm-nimble-0.20.1/bin src/nimble
/bin/sh: nim: command not found
build phase failed</pre>
