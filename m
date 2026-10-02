From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.treelog: 1.0 -> 2.0
Date: Fri, 02 Oct 2026 20:05:32 +0000
Message-ID: <567088.c5960550850@nixpkgs.nixlore.dev>
In-Reply-To: <567088@nixpkgs.nixlore.dev>
References: <567088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567088#issuecomment-5960550850
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 567088`
Commit: `a59f38a3129a23a08ed6cc6562617857830a32c8`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.nutils
- python313Packages.nutils

  ✅ 2 packages built:

- python314Packages.treelog
- python313Packages.treelog

---

python314Packages.nutils
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built nutils-9.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/nutils-9.2...OK
Repacking wheel as ./nutils-9.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nutils-9.2-py3-none-any.whl
  - treelog&lt;2,&gt;=1 not satisfied by version 2.0</pre>
