From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ebooklib: 0.19 -> 0.20
Date: Mon, 08 Dec 2025 04:27:57 +0000
Message-ID: <456201.c3624670529@nixpkgs.nixlore.dev>
In-Reply-To: <456201@nixpkgs.nixlore.dev>
References: <456201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456201#issuecomment-3624670529
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456201`
Commit: `c7b09a90071222d9b1d4110e24e1bbad96fe3db5`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- lparchive2epub
- lparchive2epub.dist

  :white_check_mark: 14 packages built:

- comic-mandown
- comic-mandown.dist
- python312Packages.comicon
- python312Packages.comicon.dist
- python312Packages.ebooklib
- python312Packages.ebooklib.dist
- python312Packages.mandown
- python312Packages.mandown.dist
- python313Packages.comicon
- python313Packages.comicon.dist
- python313Packages.ebooklib
- python313Packages.ebooklib.dist
- python313Packages.mandown
- python313Packages.mandown.dist

---

Error logs: `x86_64-linux`

lparchive2epub
<pre>unpacking source archive /nix/store/f1ivf14pj2jfi4gb4cqw9dr3l05g6dqb-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/util/all_archives.py&quot;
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
Successfully built lparchive2epub-1.3.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lparchive2epub-1.3.1-py3-none-any.whl
  - ebooklib&lt;0.19,&gt;=0.18 not satisfied by version 0.20</pre>
