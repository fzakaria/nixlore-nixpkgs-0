From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.snowflake-connector-python: 4.3.0 -> 4.8.1
Date: Sat, 07 Nov 2026 18:49:52 +0000
Message-ID: <545397.c6711571438@nixpkgs.nixlore.dev>
In-Reply-To: <545397@nixpkgs.nixlore.dev>
References: <545397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545397#issuecomment-6711571438
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545397 --checkout commit`
Commit: `8bb2ced1413a048e3b832cd5156a010f032eca9d`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- snowflake-cli

  ✅ 8 packages built:

- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.dbt-snowflake
- python313Packages.snowflake-sqlalchemy
- python314Packages.snowflake-connector-python
- python314Packages.dbt-snowflake
- python314Packages.snowflake-sqlalchemy
- python314Packages.snowflake-core

---

snowflake-cli
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built snowflake_cli-3.13.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-48833-2102406859/source/dist /nix/var/nix/builds/nix-48833-2102406859/source
Unpacking to: unpacked/snowflake_cli-3.13.1...OK
Repacking wheel as ./snowflake_cli-3.13.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-48833-2102406859/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for snowflake_cli-3.13.1-py3-none-any.whl
  - click not installed</pre>
