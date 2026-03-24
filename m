From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {cwltool,python3Packages.{cwl-{upgrader,utils},schema-salad}}: fix build
Date: Tue, 24 Mar 2026 01:01:24 +0000
Message-ID: <502396.c4114694900@nixpkgs.nixlore.dev>
In-Reply-To: <502396@nixpkgs.nixlore.dev>
References: <502396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502396#issuecomment-4114694900
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502396`
Commit: [`f3a633ab6c0bb391f00ef3d8903cdf111732b4f9`](https://github.com/NixOS/nixpkgs/commit/f3a633ab6c0bb391f00ef3d8903cdf111732b4f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f3a633ab6c0bb391f00ef3d8903cdf111732b4f9..pull/502396/head))
Merge: [`a9d79580d898b8331aeb32a66d1bbd3ea08a7517`](https://github.com/NixOS/nixpkgs/commit/a9d79580d898b8331aeb32a66d1bbd3ea08a7517)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467584670

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502396-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/55qwiy7n0pxaawnvxcr01j1312nf9yc9-python3.13-cwl-upgrader-1.2.14 \
  /nix/store/80cfcwsvyd9rkabzwgnbhcrk2hyhvm6x-python3.13-cwl-upgrader-1.2.14-dist \
  /nix/store/f6y3rk1rwd30yya9zha9aw8hz6x91mn9-python3.13-cwl-utils-0.40 \
  /nix/store/v9502p1paa1w6bdcsqpgjbh8cbhapcqi-python3.13-cwl-utils-0.40-dist \
  /nix/store/f357w0ngz43v6h19bv1id72s0gr2xqal-python3.13-schema-salad-8.9.20251102115403 \
  /nix/store/kqvgq64lznbzygh74ancw99b1i2xqbky-python3.13-schema-salad-8.9.20251102115403-dist \
  /nix/store/8abpfcylr7hx96rl4n2znfag8rb2vabw-python3.14-cwl-upgrader-1.2.14 \
  /nix/store/m3ch6k9mrycx36ylq7095kjph50h9kjh-python3.14-cwl-upgrader-1.2.14-dist \
  /nix/store/y4385lfdnxd7rqvcvs6cn9bhgsq39y3q-python3.14-cwl-utils-0.40 \
  /nix/store/95b65k82abyy2yc47vka9x2cphj2swym-python3.14-cwl-utils-0.40-dist \
  /nix/store/gjayn1jpfabyw8xc4k06anwzbr2y9cfv-python3.14-schema-salad-8.9.20251102115403 \
  /nix/store/ksfwhns72v7f537d4mdgjshqyiwxwrg4-python3.14-schema-salad-8.9.20251102115403-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502396-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jwkm2ggnhhrp7b7dssj2g03rdc4fnl0q-python3.13-cwl-upgrader-1.2.14 \
  /nix/store/v0h710jw0r0rmsz53sx74vljkaafl1h0-python3.13-cwl-upgrader-1.2.14-dist \
  /nix/store/69706rcc4fghlzdf6k91xdpmgj698jiy-python3.13-cwl-utils-0.40 \
  /nix/store/9ndzlgynmd1ggpzf53wk2nz23xv666kj-python3.13-cwl-utils-0.40-dist \
  /nix/store/xcid54lgk6mxp5xk575rcyy0v17ap325-python3.13-schema-salad-8.9.20251102115403 \
  /nix/store/z5nqywrzgrkslhlcf1ynk6aw5mfhpfqh-python3.13-schema-salad-8.9.20251102115403-dist \
  /nix/store/mva0f595dl8blgsfph3x6zhcyybf5jr1-python3.14-cwl-upgrader-1.2.14 \
  /nix/store/cdffqc2ply7njbmsnqscv2r1q7z9hrfj-python3.14-cwl-upgrader-1.2.14-dist \
  /nix/store/053lfqza1zh0xva1nds7wqv81p08flxi-python3.14-cwl-utils-0.40 \
  /nix/store/kl0ahcpj64lf9syizzfnl430l9ydyl28-python3.14-cwl-utils-0.40-dist \
  /nix/store/r4lycnf6h4sadgjf7ndj8mi5hjhxq7dw-python3.14-schema-salad-8.9.20251102115403 \
  /nix/store/a0h4m9wxf8hfw46j2k7qickc639b2xk7-python3.14-schema-salad-8.9.20251102115403-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502396-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xc2z314dg16k8zbpj7il0mdsk7lpa35q-python3.13-cwl-upgrader-1.2.14 \
  /nix/store/jg530vxqrgn97fxshqp8p0jpwxjffmyp-python3.13-cwl-upgrader-1.2.14-dist \
  /nix/store/xarwiizr6cx27l4j12wzaph4lbj6hw50-python3.13-cwl-utils-0.40 \
  /nix/store/9z1pdw911f1mn8xsyacb4hgqwj48d6b3-python3.13-cwl-utils-0.40-dist \
  /nix/store/rvbbfks6xqfkzckhb4wfcnyrk2h838j0-python3.13-schema-salad-8.9.20251102115403 \
  /nix/store/yzwz17a8p46vn9x1fk7hr85pb3yn905r-python3.13-schema-salad-8.9.20251102115403-dist \
  /nix/store/hw1hfmnwclr8d7d4rdj0vfdjhxi52z8n-python3.14-cwl-upgrader-1.2.14 \
  /nix/store/ndgjhian88rivdcd0wfv6508pf8s7clh-python3.14-cwl-upgrader-1.2.14-dist \
  /nix/store/i1858g0i1hpyci76i57w85hpxxpm64bl-python3.14-cwl-utils-0.40 \
  /nix/store/vwh1mjly4asapsnh5kswh44qfgdb18rx-python3.14-cwl-utils-0.40-dist \
  /nix/store/fd9127r8kyh5nxb6wf4jgc9f9vfcsydb-python3.14-schema-salad-8.9.20251102115403 \
  /nix/store/rh21s9fwli9j0iiy3pra28j1i3yj0rwx-python3.14-schema-salad-8.9.20251102115403-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502396-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j317s81y3w8nvf9b2r0bsa0v1rzp4mhx-cwltool-3.1.20251031082601 \
  /nix/store/3hnnbz0kj9mvyyy1f9wpf23x5yqwkpjx-cwltool-3.1.20251031082601-dist \
  /nix/store/v8mn3bp45l0zg7ys88xljkiy05r9k0dx-python3.13-cwl-upgrader-1.2.14 \
  /nix/store/v12922vkjlj837vlyxzpmfisi8f79cz5-python3.13-cwl-upgrader-1.2.14-dist \
  /nix/store/nm9z8fwbn2970j0zi8i9lmxwnb46zs3s-python3.13-cwl-utils-0.40 \
  /nix/store/84k08xfyszbxv9yxwwbfjd8xk2kmrw1b-python3.13-cwl-utils-0.40-dist \
  /nix/store/x33fr7rpn1niijdpqhpgd2p8a98yrpq2-python3.13-schema-salad-8.9.20251102115403 \
  /nix/store/5q5p9fwhn96x4f6256cm2ihrb8qy56ir-python3.13-schema-salad-8.9.20251102115403-dist \
  /nix/store/zgc39dx4drhlx1ggif1245sjyszb0iwx-python3.14-cwl-upgrader-1.2.14 \
  /nix/store/nxmspdia9gihi2ppiirkjpmmy2vrzzld-python3.14-cwl-upgrader-1.2.14-dist \
  /nix/store/c11nqrj034qfh8zb5pm95bnnxzl0pd8s-python3.14-cwl-utils-0.40 \
  /nix/store/bqbq83qhgbgmnk3dlrd1rrz3xcp8q1gx-python3.14-cwl-utils-0.40-dist \
  /nix/store/2qzw2fcvpz26f6agbfpczw8bgq27c7x9-python3.14-schema-salad-8.9.20251102115403 \
  /nix/store/rb76ram1pmj9fas36j1rpqfcc4dw4f5c-python3.14-schema-salad-8.9.20251102115403-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

  :white_check_mark: 12 packages built:

- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist

---

Error logs: `x86_64-linux`

cwltool
<pre>SKIPPED [1] tests/test_subgraph.py:324: Requires the docker executable on the system path.
SKIPPED [1] tests/test_examples.py:1315: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:116: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:171: Requires the docker executable on the system path.
SKIPPED [1] tests/test_tmpdir.py:229: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_examples.py:1382: Requires the docker executable on the system path.
SKIPPED [4] tests/test_examples.py:1397: Requires the docker executable on the system path.
SKIPPED [4] tests/test_examples.py:1419: Requires the docker executable on the system path.
SKIPPED [11] tests/test_toolargparse.py:207: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:251: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_iwdr.py:315: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:74: Requires the podman executable on the system path.
SKIPPED [1] tests/test_js_sandbox.py:94: Requires the singularity executable on the system path.
SKIPPED [1] tests/test_misc_cli.py:49: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:24: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:48: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:81: Requires the docker executable on the system path.
SKIPPED [1] tests/test_iwdr.py:190: Requires the docker executable on the system path.
FAILED tests/test_mpi.py::test_singularity - schema_salad.exceptions.ValidationException: checking field &#x27;requirements&#x27;
========== 1 failed, 503 passed, 180 skipped, 791 warnings in 38.69s ===========</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

  :white_check_mark: 12 packages built:

- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist

---

Error logs: `aarch64-linux`

cwltool
<pre>patching script interpreter paths in /nix/store/svdxyy8782r8d3bkif804rfg597n2cb1-cwltool-3.1.20251031082601-dist
Rewriting #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 to #!/nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12
wrapping `/nix/store/pnfz7xvsi8s1ak73qywhp745k7xn01av-cwltool-3.1.20251031082601/bin/cwltool&#x27;...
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
Check whether the following modules can be imported: cwltool
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;test_singularity&quot; does not match any paths. Aborting</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- cwltool
- cwltool.dist

  :white_check_mark: 12 packages built:

- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist

---

Error logs: `x86_64-darwin`

cwltool
<pre>Rewriting #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 to #!/nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12
wrapping `/nix/store/ikh3ywszcijkvcdfx14yqhw834gc2m4i-cwltool-3.1.20251031082601/bin/cwltool&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 1 minutes 43 seconds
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
Check whether the following modules can be imported: cwltool
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
Disabled tests path glob &quot;test_cache_default_literal_file&quot; does not match any paths. Aborting</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- cwltool
- cwltool.dist
- python313Packages.cwl-upgrader
- python313Packages.cwl-upgrader.dist
- python313Packages.cwl-utils
- python313Packages.cwl-utils.dist
- python313Packages.schema-salad
- python313Packages.schema-salad.dist
- python314Packages.cwl-upgrader
- python314Packages.cwl-upgrader.dist
- python314Packages.cwl-utils
- python314Packages.cwl-utils.dist
- python314Packages.schema-salad
- python314Packages.schema-salad.dist
