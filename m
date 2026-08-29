From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pre-commit: 4.5.1 -> 4.6.2; cleanup
Date: Sat, 29 Aug 2026 20:45:46 +0000
Message-ID: <557750.c5464790940@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750#issuecomment-5464790940
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557750`
Commit: `a61dc66ea8a843fb9fbdedd72fb296761fe62449`

---
### `x86_64-linux`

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
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/cpfsw0l9ilgzz20dm66g91h4hphk7nsv-jj-pre-push-0.5.1/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>
