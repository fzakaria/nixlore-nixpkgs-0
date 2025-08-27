From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.open-clip-torch: 3.0.0 -> 3.1.0
Date: Wed, 27 Aug 2025 17:10:17 +0000
Message-ID: <437562.c3229043592@nixpkgs.nixlore.dev>
In-Reply-To: <437562@nixpkgs.nixlore.dev>
References: <437562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437562#issuecomment-3229043592
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 437562`
Commit: `8d7354a02c51780127540e7d00c8d75f111ac3d1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rclip
- rclip.dist

  :white_check_mark: 4 packages built:

- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist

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
  - open-clip-torch<3.0.0,>=2.24.0 not satisfied by version 3.1.0</pre>
