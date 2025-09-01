From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tencentcloud-sdk-python: 3.0.1452 -> 3.0.1453
Date: Mon, 01 Sep 2025 12:38:43 +0000
Message-ID: <439141.c3242206610@nixpkgs.nixlore.dev>
In-Reply-To: <439141@nixpkgs.nixlore.dev>
References: <439141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439141#issuecomment-3242206610
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439141`
Commit: `ed855914185c2c045847fd0dd71ff59594122e6b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- open-webui
- open-webui.dist

  :white_check_mark: 4 packages built:

- python312Packages.tencentcloud-sdk-python
- python312Packages.tencentcloud-sdk-python.dist
- python313Packages.tencentcloud-sdk-python
- python313Packages.tencentcloud-sdk-python.dist

---

Error logs: `x86_64-linux`

open-webui
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built open_webui-0.6.25-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/open_webui-0.6.25...OK
Repacking wheel as ./open_webui-0.6.25-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_webui-0.6.25-py3-none-any.whl
  - rapidocr-onnxruntime not installed</pre>
