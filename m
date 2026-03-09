From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.datamodel-code-generator: update dependencies
Date: Mon, 09 Mar 2026 03:09:31 +0000
Message-ID: <498101.c4020795779@nixpkgs.nixlore.dev>
In-Reply-To: <498101@nixpkgs.nixlore.dev>
References: <498101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498101#issuecomment-4020795779
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 498101`
Commit: `a91aea24eff5e3a4658568da0eae609edceaedd8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python314Packages.compliance-trestle
- python314Packages.compliance-trestle.dist

  :white_check_mark: 4 packages built:

- datamodel-code-generator (python313Packages.datamodel-code-generator)
- datamodel-code-generator.dist (python313Packages.datamodel-code-generator.dist)
- python314Packages.datamodel-code-generator
- python314Packages.datamodel-code-generator.dist

---

Error logs: `x86_64-linux`

python313Packages.compliance-trestle
<pre>unpacking source archive /nix/store/i0vq3mlddf9k3bvigaa2hx29cvh2h1y6-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/version.json&quot;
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
Successfully built compliance_trestle-3.11.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for compliance_trestle-3.11.0-py3-none-any.whl
  - cryptography==46.0.3 not satisfied by version 46.0.4</pre>
