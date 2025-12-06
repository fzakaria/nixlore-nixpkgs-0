From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onecache: 0.7.1 -> 0.8.0
Date: Sat, 06 Dec 2025 20:53:23 +0000
Message-ID: <461822.c3621108297@nixpkgs.nixlore.dev>
In-Reply-To: <461822@nixpkgs.nixlore.dev>
References: <461822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461822#issuecomment-3621108297
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461822`
Commit: `18bb533e337d74f2b29167fd5fa949c836b2701a`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.aiosonic
- python312Packages.aiosonic.dist
- python313Packages.aiosonic
- python313Packages.aiosonic.dist

  :white_check_mark: 4 packages built:

- python312Packages.onecache
- python312Packages.onecache.dist
- python313Packages.onecache
- python313Packages.onecache.dist

---

Error logs: `x86_64-linux`

python312Packages.aiosonic
<pre>unpacking source archive /nix/store/kmm8mi799n8ybp2v53409cdv7zsxrj3l-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tox.ini&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built aiosonic-0.26.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aiosonic-0.26.0-py3-none-any.whl
  - onecache&lt;0.8.0,&gt;=0.7.0 not satisfied by version 0.8.0</pre>
