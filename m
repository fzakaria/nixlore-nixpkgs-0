From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.okonomiyaki: drop stale substituteInPlace, unbreak darwin
Date: Fri, 12 Sep 2025 10:04:20 +0000
Message-ID: <442319.c3284645184@nixpkgs.nixlore.dev>
In-Reply-To: <442319@nixpkgs.nixlore.dev>
References: <442319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442319#issuecomment-3284645184
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442319 --extra-nixpkgs-config '{  }'`
Commit: `dbd51bb6990fdff70b8c73f4df09de129805d199`

---
### `x86_64-darwin`

  :x: 6 packages failed to build:

- fusesoc
- fusesoc.dist
- python312Packages.simplesat
- python312Packages.simplesat.dist
- python313Packages.simplesat
- python313Packages.simplesat.dist

  :white_check_mark: 4 packages built:

- python312Packages.okonomiyaki
- python312Packages.okonomiyaki.dist
- python313Packages.okonomiyaki
- python313Packages.okonomiyaki.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- fusesoc
- fusesoc.dist
- python312Packages.simplesat
- python312Packages.simplesat.dist
- python313Packages.simplesat
- python313Packages.simplesat.dist

  :white_check_mark: 4 packages built:

- python312Packages.okonomiyaki
- python312Packages.okonomiyaki.dist
- python313Packages.okonomiyaki
- python313Packages.okonomiyaki.dist

---

Error logs: `x86_64-darwin`

python312Packages.simplesat
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.12-simplesat-0.9.2.drv-0/ in /nix/store/9ixbmq8sa0s419qiwwsp6nl1ncpiisdj-python3.12-simplesat-0.9.2...
patching script interpreter paths in /nix/store/9ixbmq8sa0s419qiwwsp6nl1ncpiisdj-python3.12-simplesat-0.9.2
stripping (with command strip and flags -S) in  /nix/store/9ixbmq8sa0s419qiwwsp6nl1ncpiisdj-python3.12-simplesat-0.9.2/lib
checking for references to /private/tmp/nix-build-python3.12-simplesat-0.9.2.drv-0/ in /nix/store/zf7vpgqlk58riq1pvc484n2yyly320wh-python3.12-simplesat-0.9.2-dist...
patching script interpreter paths in /nix/store/zf7vpgqlk58riq1pvc484n2yyly320wh-python3.12-simplesat-0.9.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: simplesat
Running phase: pytestCheckPhase
Executing pytestCheckPhase
substituteStream() in derivation python3.12-simplesat-0.9.2: ERROR: pattern assertRaisesRegexp doesn&#x27;t match anything in file &#x27;simplesat/tests/test_pool.py&#x27;</pre>

python313Packages.simplesat
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.13-simplesat-0.9.2.drv-0/ in /nix/store/jzi057y6sk14l7qr7jh5frapb1wxhzc6-python3.13-simplesat-0.9.2...
patching script interpreter paths in /nix/store/jzi057y6sk14l7qr7jh5frapb1wxhzc6-python3.13-simplesat-0.9.2
stripping (with command strip and flags -S) in  /nix/store/jzi057y6sk14l7qr7jh5frapb1wxhzc6-python3.13-simplesat-0.9.2/lib
checking for references to /private/tmp/nix-build-python3.13-simplesat-0.9.2.drv-0/ in /nix/store/j67bn5kjb25g4xma60l311d51nclpx9c-python3.13-simplesat-0.9.2-dist...
patching script interpreter paths in /nix/store/j67bn5kjb25g4xma60l311d51nclpx9c-python3.13-simplesat-0.9.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: simplesat
Running phase: pytestCheckPhase
Executing pytestCheckPhase
substituteStream() in derivation python3.13-simplesat-0.9.2: ERROR: pattern assertRaisesRegexp doesn&#x27;t match anything in file &#x27;simplesat/tests/test_pool.py&#x27;</pre>

---

Error logs: `aarch64-darwin`

python312Packages.simplesat
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.12-simplesat-0.9.2.drv-0/ in /nix/store/lcczvdr4g9vkhfsznmy7cknyz9fy404q-python3.12-simplesat-0.9.2...
patching script interpreter paths in /nix/store/lcczvdr4g9vkhfsznmy7cknyz9fy404q-python3.12-simplesat-0.9.2
stripping (with command strip and flags -S) in  /nix/store/lcczvdr4g9vkhfsznmy7cknyz9fy404q-python3.12-simplesat-0.9.2/lib
checking for references to /private/tmp/nix-build-python3.12-simplesat-0.9.2.drv-0/ in /nix/store/binrq8nkxlan4lmyg6znc0b3sl1443ag-python3.12-simplesat-0.9.2-dist...
patching script interpreter paths in /nix/store/binrq8nkxlan4lmyg6znc0b3sl1443ag-python3.12-simplesat-0.9.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: simplesat
Running phase: pytestCheckPhase
Executing pytestCheckPhase
substituteStream() in derivation python3.12-simplesat-0.9.2: ERROR: pattern assertRaisesRegexp doesn&#x27;t match anything in file &#x27;simplesat/tests/test_pool.py&#x27;</pre>

python313Packages.simplesat
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-python3.13-simplesat-0.9.2.drv-0/ in /nix/store/9sd0yyxiyddfh1m2jdyr0j0hpzjspdm5-python3.13-simplesat-0.9.2...
patching script interpreter paths in /nix/store/9sd0yyxiyddfh1m2jdyr0j0hpzjspdm5-python3.13-simplesat-0.9.2
stripping (with command strip and flags -S) in  /nix/store/9sd0yyxiyddfh1m2jdyr0j0hpzjspdm5-python3.13-simplesat-0.9.2/lib
checking for references to /private/tmp/nix-build-python3.13-simplesat-0.9.2.drv-0/ in /nix/store/b03ghbsrd1g7036y25pjab29nqk1kd4l-python3.13-simplesat-0.9.2-dist...
patching script interpreter paths in /nix/store/b03ghbsrd1g7036y25pjab29nqk1kd4l-python3.13-simplesat-0.9.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: simplesat
Running phase: pytestCheckPhase
Executing pytestCheckPhase
substituteStream() in derivation python3.13-simplesat-0.9.2: ERROR: pattern assertRaisesRegexp doesn&#x27;t match anything in file &#x27;simplesat/tests/test_pool.py&#x27;</pre>
