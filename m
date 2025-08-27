From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ray: 2.48.0 -> 2.49.0
Date: Wed, 27 Aug 2025 08:49:20 +0000
Message-ID: <437447.c3227342071@nixpkgs.nixlore.dev>
In-Reply-To: <437447@nixpkgs.nixlore.dev>
References: <437447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437447#issuecomment-3227342071
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437447`
Commit: `8337fead5e0b4852fe4c7d14128427d314a56547`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.pyiceberg
- python312Packages.pyiceberg.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist

  :white_check_mark: 4 packages built:

- python312Packages.ray
- python312Packages.ray.dist
- python313Packages.ray
- python313Packages.ray.dist

---

Error logs: `x86_64-linux`

python312Packages.pyiceberg
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[1/1] Cythonizing pyiceberg/avro/decoder_fast.pyx
Successfully built pyiceberg-0.9.1-cp312-cp312-manylinux_2_40_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pyiceberg-0.9.1...OK
Repacking wheel as ./pyiceberg-0.9.1-cp312-cp312-manylinux_2_40_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyiceberg-0.9.1-cp312-cp312-manylinux_2_40_x86_64.whl
  - cachetools<6.0.0,>=5.5.0 not satisfied by version 6.1.0</pre>

python313Packages.pyiceberg
<pre>Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[1/1] Cythonizing pyiceberg/avro/decoder_fast.pyx
Successfully built pyiceberg-0.9.1-cp313-cp313-manylinux_2_40_x86_64.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pyiceberg-0.9.1...OK
Repacking wheel as ./pyiceberg-0.9.1-cp313-cp313-manylinux_2_40_x86_64.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyiceberg-0.9.1-cp313-cp313-manylinux_2_40_x86_64.whl
  - cachetools<6.0.0,>=5.5.0 not satisfied by version 6.1.0</pre>
