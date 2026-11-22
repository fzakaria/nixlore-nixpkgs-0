From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.a2a-sdk: 1.3.0 -> 1.3.1
Date: Sun, 22 Nov 2026 13:15:43 +0000
Message-ID: <591701.c7079682287@nixpkgs.nixlore.dev>
In-Reply-To: <591701@nixpkgs.nixlore.dev>
References: <591701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591701#issuecomment-7079682287
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 591701`
Commit: `76dd59246e93f2ebb23dbcf4c3f92737cbb08b3b`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python314Packages.crewai
- python313Packages.crewai
- crewai

  ✅ 3 packages built:

- python314Packages.a2a-sdk
- python313Packages.a2a-sdk
- litellm

---

python314Packages.crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>
