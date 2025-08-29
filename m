From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.webdataset: 0.2.107 -> 0.3.2
Date: Fri, 29 Aug 2025 10:19:26 +0000
Message-ID: <438173.c3236524646@nixpkgs.nixlore.dev>
In-Reply-To: <438173@nixpkgs.nixlore.dev>
References: <438173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438173#issuecomment-3236524646
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438173`
Commit: `3deb3f78d9c173fde416a1facec2a648431002ec`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rclip
- rclip.dist

  :white_check_mark: 8 packages built:

- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.webdataset
- python312Packages.webdataset.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.webdataset
- python313Packages.webdataset.dist

---

Error logs: `x86_64-linux`

rclip
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rclip-2.0.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/rclip-2.0.5...OK
Repacking wheel as ./rclip-2.0.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rclip-2.0.5-py3-none-any.whl
  - open-clip-torch<3.0.0,>=2.24.0 not satisfied by version 3.0.0</pre>
