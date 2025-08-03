From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python313Packages.scrypt: 0.8.27 -> 0.8.29
Date: Sun, 03 Aug 2025 06:44:52 +0000
Message-ID: <430542.c3147536235@nixpkgs.nixlore.dev>
In-Reply-To: <430542@nixpkgs.nixlore.dev>
References: <430542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430542#issuecomment-3147536235
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 430542`
Commit: `60578704388a4d144dbfd4e1fb4addc2c07b88e5`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.ciscoconfparse2
- python312Packages.ciscoconfparse2.dist
- python313Packages.ciscoconfparse2
- python313Packages.ciscoconfparse2.dist

  :white_check_mark: 4 packages built:

- python312Packages.scrypt
- python312Packages.scrypt.dist
- python313Packages.scrypt
- python313Packages.scrypt.dist

---

Error logs: `x86_64-linux`

python312Packages.ciscoconfparse2
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built ciscoconfparse2-0.8.17-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ciscoconfparse2-0.8.17...OK
Repacking wheel as ./ciscoconfparse2-0.8.17-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ciscoconfparse2-0.8.17-py3-none-any.whl
  - scrypt==0.8.27 not satisfied by version 0.8.29</pre>
