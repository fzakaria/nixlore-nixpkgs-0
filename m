From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] uv: 0.9.17 -> 0.9.18
Date: Wed, 17 Dec 2025 10:11:58 +0000
Message-ID: <471547.c3664634825@nixpkgs.nixlore.dev>
In-Reply-To: <471547@nixpkgs.nixlore.dev>
References: <471547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471547#issuecomment-3664634825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471547`
Commit: `adc8a82576aab226c9387b4350db9f849f77a111`

---
### `x86_64-linux`

  :white_check_mark: 40 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- prek
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- servo
- uv
- windmill

---
### `aarch64-linux`

  :white_check_mark: 40 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- crewai (python313Packages.crewai)
- crewai.dist (python313Packages.crewai.dist)
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- prek
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.crewai
- python312Packages.crewai.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- servo
- uv
- windmill

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- prek

  :white_check_mark: 29 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- uv

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- prek

  :white_check_mark: 29 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prefect (python312Packages.prefect, python313Packages.prefect)
- prefect.dist (python312Packages.prefect.dist, python313Packages.prefect.dist)
- python312Packages.bentoml
- python312Packages.bentoml.dist
- python312Packages.nox
- python312Packages.nox.dist
- python312Packages.uv
- python312Packages.uv.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- uv

---

Error logs: `x86_64-darwin`

prek
<pre>
  Cancelling [ 00:00:09] ==&gt;         51/215: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::run local

        PASS [   0.601s] prek::run invalid_entry
  Cancelling [ 00:00:09] ==&gt;         51/215: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::run local

        PASS [   0.481s] prek::run local[4A
------------
     Summary [   9.687s] 52/215 tests run: 51 passed, 1 failed, 108 skipped
        FAIL [   0.565s] prek::run init_nonexistent_repo
warning: 163/215 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:09] ==&gt;         52/215: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::run local

error: test run failed                                       </pre>

---

Error logs: `aarch64-darwin`

prek
<pre>
    thread &#x27;workspace_install_hooks&#x27; (34089845) panicked at /nix/var/nix/builds/nix-2045-1831974533/prek-0.2.17-vendor/insta-1.43.2/src/runtime.rs:694:13:
    snapshot assertion for &#x27;workspace_install_hooks-2&#x27; failed in line 838
    note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

  Cancelling due to test failure: 1 test still running
  Cancelling [ 00:00:02] =&gt;          22/215: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::install workspace_install
  Cancelling [ 00:00:02] =&gt;          22/215: 1 running, 0 passed, 0 skipped
             [ 00:00:00] prek::install workspace_install
        PASS [   0.148s] prek::install workspace_install
  Cancelling [ 00:00:02] =&gt;          23/215: 0 running, 0 passed, 0 skipped

------------
     Summary [   2.600s] 23/215 tests run: 22 passed, 1 failed, 108 skipped
        FAIL [   0.085s] prek::install workspace_install_hooks
warning: 192/215 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  Cancelling [ 00:00:02] =&gt;          23/215: 0 running, 0 passed, 0 skipped

error: test run failed                                       </pre>
