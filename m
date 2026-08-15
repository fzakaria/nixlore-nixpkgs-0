From: "agilesteel" <agilesteel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] coursier: fix update script, restrict platforms, misc cleanup
Date: Sat, 15 Aug 2026 00:52:34 +0000
Message-ID: <552784.c5299624572@nixpkgs.nixlore.dev>
In-Reply-To: <552784@nixpkgs.nixlore.dev>
References: <552784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552784#issuecomment-5299624572
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552784`
Commit: `3747e0844422099dda4131c786069604c58cd3a7`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- jj-pre-push

  :white_check_mark: 6 packages built:

- changedetection-io
- coursier
- pre-commit
- python313Packages.pyppeteer-ng
- python314Packages.pyppeteer-ng
- scala-runners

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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jj_pre_push-0.5.1-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed jj_pre_push-0.5.1-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/k77fdj4mjr1fcjav81vzqfk3h7d3ik43-jj-pre-push-0.5.1/share/bash-completion/completions/jj-pre-push.bash&#x27; does not exist or has zero size</pre>
