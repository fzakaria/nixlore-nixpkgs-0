From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tencentcloud-sdk-python: 3.0.1453 -> 3.0.1454
Date: Tue, 02 Sep 2025 16:43:40 +0000
Message-ID: <439615.c3246071128@nixpkgs.nixlore.dev>
In-Reply-To: <439615@nixpkgs.nixlore.dev>
References: <439615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439615#issuecomment-3246071128
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439615`
Commit: `a28c98e867be6db4df891f1d2b880d5f40e271f3`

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
