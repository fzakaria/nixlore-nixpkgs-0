From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.cloudcheck: 7.2.11 -> 11.0.0
Date: Tue, 23 Jun 2026 16:24:14 +0000
Message-ID: <534386.c4781260690@nixpkgs.nixlore.dev>
In-Reply-To: <534386@nixpkgs.nixlore.dev>
References: <534386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534386#issuecomment-4781260690
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 534386`
Commit: `3d4eab4c41992e02a59e8ee47a8eed889472eeca`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 5 packages built:

- baddns
- cloudcheck (python313Packages.cloudcheck)
- python313Packages.blastdns
- python314Packages.blastdns
- python314Packages.cloudcheck

---

bbot
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting POETRY_DYNAMIC_VERSIONING_BYPASS to 2.7.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bbot-2.7.2-py3-none-any.whl
Finished creating a wheel...
/build/bbot-2.7.2/dist /build/bbot-2.7.2
Unpacking to: unpacked/bbot-2.7.2...OK
Repacking wheel as ./bbot-2.7.2-py3-none-any.whl...OK
/build/bbot-2.7.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bbot-2.7.2-py3-none-any.whl
  - cloudcheck&lt;8.0.0,&gt;=7.2.11 not satisfied by version 11.0.0</pre>
