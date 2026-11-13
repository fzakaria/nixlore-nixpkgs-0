From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.snowflake-sqlalchemy: 1.8.2 -> 2.1.0
Date: Fri, 13 Nov 2026 01:17:08 +0000
Message-ID: <587455.c6840873136@nixpkgs.nixlore.dev>
In-Reply-To: <587455@nixpkgs.nixlore.dev>
References: <587455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587455#issuecomment-6840873136
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587455 --checkout commit`
Commit: `e063d7e1e68da28f8bbc71b9674a6bb141546425`

---
### `aarch64-darwin`

  ❌ 2 packages failed to build:

- python314Packages.snowflake-sqlalchemy
- python313Packages.snowflake-sqlalchemy

---

python314Packages.snowflake-sqlalchemy
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built snowflake_sqlalchemy-2.1.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snowflake_sqlalchemy-2.1.0-py3-none-any.whl
  - snowflake-connector-python&lt;6.0,&gt;=5.1.0 not satisfied by version 4.8.1</pre>
