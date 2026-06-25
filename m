From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cloudcheck: 11.0.0 -> 11.1.0
Date: Thu, 25 Jun 2026 12:17:28 +0000
Message-ID: <535234.c4799110623@nixpkgs.nixlore.dev>
In-Reply-To: <535234@nixpkgs.nixlore.dev>
References: <535234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535234#issuecomment-4799110623
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535234`
Commit: `0843fd659b1d21ba94c17df37d166795acebda75`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 3 packages built:

- baddns
- cloudcheck (python313Packages.cloudcheck)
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
  - cloudcheck&lt;8.0.0,&gt;=7.2.11 not satisfied by version 11.1.0</pre>
