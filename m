From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pre-commit: 4.6.2 -> 4.7.0
Date: Sat, 17 Oct 2026 02:00:58 +0000
Message-ID: <575067.c6228247215@nixpkgs.nixlore.dev>
In-Reply-To: <575067@nixpkgs.nixlore.dev>
References: <575067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575067#issuecomment-6228247215
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575067 --additional-package pre-commit.tests.check-meta-hooks`
Commit: `d53586e36c03eec6f19458d0274a14a3923ebc46`

---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- pre-commit.tests.check-meta-hooks

  :white_check_mark: 7 packages built:

- changedetection-io
- jj-pre-push
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- tt-smi
- tt-system-tools

---
### `aarch64-linux`

  :white_check_mark: 1 test built:

- pre-commit.tests.check-meta-hooks

  :white_check_mark: 7 packages built:

- changedetection-io
- jj-pre-push
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- tt-smi
- tt-system-tools

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- jj-pre-push

  :white_check_mark: 1 test built:

- pre-commit.tests.check-meta-hooks

  :white_check_mark: 4 packages built:

- changedetection-io
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng

---

jj-pre-push
<pre>Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jj_pre_push-0.5.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jj_pre_push-0.5.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
Executing pypaInstallPhase
Successfully installed jj_pre_push-0.5.1-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/42hhff2khhavp8pk5lkms99s4sswbs9g-jj-pre-push-0.5.1/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>
