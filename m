From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python314Packages.ploomber-core: disable outdated tests; ...ploomber-extension:drop
Date: Mon, 23 Feb 2026 22:47:35 +0000
Message-ID: <491152.c3947770210@nixpkgs.nixlore.dev>
In-Reply-To: <491152@nixpkgs.nixlore.dev>
References: <491152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491152#issuecomment-3947770210
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491152`
Commit: [`77af16e78b08216ee3d30e3065a408a7f348ddde`](https://github.com/NixOS/nixpkgs/commit/77af16e78b08216ee3d30e3065a408a7f348ddde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77af16e78b08216ee3d30e3065a408a7f348ddde..pull/491152/head))
Merge: [`1d1211c9883764fb54a0781697d5dc723d681233`](https://github.com/NixOS/nixpkgs/commit/1d1211c9883764fb54a0781697d5dc723d681233)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22327965448

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491152-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fvqkh37gn34nn9rpzkdhsl9x7kkd1rry-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/barbinrfsy3m38xawigjqhpxwqb5fvaf-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/3yzrv13v7n4qg52jk6v88z6s9fd0rnw7-python3.13-ploomber-core-0.2.27 \
  /nix/store/kyba5jf9yc9ls098hkfggnkrxms6k92s-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/5bclr3baxpsmwjqkry146lma97lr56rf-python3.14-jupysql-plugin-0.4.5 \
  /nix/store/f3r031g8y0w583zq0ci33nj5z8g578sz-python3.14-jupysql-plugin-0.4.5-dist \
  /nix/store/7nq2m74hwylff6y900pvs9hzl49fdd5h-python3.14-ploomber-core-0.2.27 \
  /nix/store/1s6jmsrzkw73iznw00zgdh5pqf4g5yjd-python3.14-ploomber-core-0.2.27-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491152-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k892ihmvrpg0lh1vxl7ppn6gwk2hk8ch-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/ilw349pmd0hv7f1qcxhz9gi7n9h7xhlx-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/83pmw898sifhl1icbgyv4vrmli4naz5d-python3.13-ploomber-core-0.2.27 \
  /nix/store/7f0p3d0x04xij16jc4zshdjfy5j16nwa-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/qmhcd7604jryf1iifz9isd3a99vnchaa-python3.14-jupysql-plugin-0.4.5 \
  /nix/store/00l8rkj9qqsnjxwchb0mfpypk9lzzjiy-python3.14-jupysql-plugin-0.4.5-dist \
  /nix/store/vxvcd1y1w87bsfvcw95fczddaa7i3m8d-python3.14-ploomber-core-0.2.27 \
  /nix/store/ayqm810ix1f6kkga8p8mf8avii65m1na-python3.14-ploomber-core-0.2.27-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491152-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gcj0mr3nfs0r2k54w12f3qjnx2473gmf-python3.13-jupysql-plugin-0.4.5 \
  /nix/store/0ljkfzi42rds7pc3kwryarr2k0yncd5f-python3.13-jupysql-plugin-0.4.5-dist \
  /nix/store/l1hndn8xpy71xwvmly4slfzmhrmp4slq-python3.13-ploomber-core-0.2.27 \
  /nix/store/pfza4qq4dqsncx403pjw0w74wa46sil4-python3.13-ploomber-core-0.2.27-dist \
  /nix/store/yv1a5qflzl1z87mxz1hldiqg7cizmgvx-python3.14-jupysql-plugin-0.4.5 \
  /nix/store/jwsxiyhg3bqw8a2aw5r2rp74nli3mf0l-python3.14-jupysql-plugin-0.4.5-dist \
  /nix/store/xlwa56w3s6njwajg2p4719g57q50w6gr-python3.14-ploomber-core-0.2.27 \
  /nix/store/c5nq149c119qip2frhbyj73bdc3zc6ch-python3.14-ploomber-core-0.2.27-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.jupysql
- python313Packages.jupysql.dist
- python314Packages.jupysql
- python314Packages.jupysql.dist

  :white_check_mark: 8 packages built:

- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist

---

Error logs: `x86_64-linux`

python313Packages.jupysql
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/hs8g4jd4zqw4y35dlwzn9ka3fs14c5f9-python3.13-jupysql-0.38-dist
checking for references to /build/ in /nix/store/hs8g4jd4zqw4y35dlwzn9ka3fs14c5f9-python3.13-jupysql-0.38-dist...
patching script interpreter paths in /nix/store/hs8g4jd4zqw4y35dlwzn9ka3fs14c5f9-python3.13-jupysql-0.38-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sql
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;src/tests/integration&quot; does not match any paths. Aborting</pre>

python314Packages.jupysql
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/ppqlpsf9i36nm78nmnn7nd3082wjxdg3-python3.14-jupysql-0.38-dist
checking for references to /build/ in /nix/store/ppqlpsf9i36nm78nmnn7nd3082wjxdg3-python3.14-jupysql-0.38-dist...
patching script interpreter paths in /nix/store/ppqlpsf9i36nm78nmnn7nd3082wjxdg3-python3.14-jupysql-0.38-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sql
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;src/tests/integration&quot; does not match any paths. Aborting</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.jupysql
- python313Packages.jupysql.dist
- python314Packages.jupysql
- python314Packages.jupysql.dist

  :white_check_mark: 8 packages built:

- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist

---

Error logs: `aarch64-linux`

python313Packages.jupysql
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/6qi0nmqas92nwig1f6x21kn7bv0s9xlv-python3.13-jupysql-0.38-dist
checking for references to /build/ in /nix/store/6qi0nmqas92nwig1f6x21kn7bv0s9xlv-python3.13-jupysql-0.38-dist...
patching script interpreter paths in /nix/store/6qi0nmqas92nwig1f6x21kn7bv0s9xlv-python3.13-jupysql-0.38-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sql
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;src/tests/integration&quot; does not match any paths. Aborting</pre>

python314Packages.jupysql
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/b6iq8inhy3s65mib8dc62li57sc073xi-python3.14-jupysql-0.38-dist
checking for references to /build/ in /nix/store/b6iq8inhy3s65mib8dc62li57sc073xi-python3.14-jupysql-0.38-dist...
patching script interpreter paths in /nix/store/b6iq8inhy3s65mib8dc62li57sc073xi-python3.14-jupysql-0.38-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sql
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;src/tests/integration&quot; does not match any paths. Aborting</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.jupysql
- python313Packages.jupysql.dist
- python314Packages.jupysql
- python314Packages.jupysql.dist

  :white_check_mark: 8 packages built:

- python313Packages.jupysql-plugin
- python313Packages.jupysql-plugin.dist
- python313Packages.ploomber-core
- python313Packages.ploomber-core.dist
- python314Packages.jupysql-plugin
- python314Packages.jupysql-plugin.dist
- python314Packages.ploomber-core
- python314Packages.ploomber-core.dist

---

Error logs: `aarch64-darwin`

python313Packages.jupysql
<pre>stripping (with command strip and flags -S) in  /nix/store/5p0mpn7yzm32savcwwn6a5s8dk4p9568-python3.13-jupysql-0.38/lib
checking for references to /nix/build/nix-3567-612028149/ in /nix/store/dlvw5lczhlzarapzm78dz9vswz4mybxf-python3.13-jupysql-0.38-dist...
patching script interpreter paths in /nix/store/dlvw5lczhlzarapzm78dz9vswz4mybxf-python3.13-jupysql-0.38-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sql
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;src/tests/integration&quot; does not match any paths. Aborting</pre>

python314Packages.jupysql
<pre>stripping (with command strip and flags -S) in  /nix/store/j0crkn21pcwb8zgs0zfjv3jwfa41arf1-python3.14-jupysql-0.38/lib
checking for references to /nix/build/nix-3567-612028150/ in /nix/store/9pyd6lhgd7dln734rprv6srww49yvc5d-python3.14-jupysql-0.38-dist...
patching script interpreter paths in /nix/store/9pyd6lhgd7dln734rprv6srww49yvc5d-python3.14-jupysql-0.38-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: sql
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;src/tests/integration&quot; does not match any paths. Aborting</pre>
