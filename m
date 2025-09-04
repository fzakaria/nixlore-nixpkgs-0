From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.tencentcloud-sdk-python: 3.0.1454 -> 3.0.1455
Date: Thu, 04 Sep 2025 14:24:38 +0000
Message-ID: <440057.c3253994070@nixpkgs.nixlore.dev>
In-Reply-To: <440057@nixpkgs.nixlore.dev>
References: <440057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440057#issuecomment-3253994070
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440057`
Commit: `4a48b92b805b40d48077dd4cae0f119323c8933b`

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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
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
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for open_webui-0.6.25-py3-none-any.whl
  - rapidocr-onnxruntime not installed</pre>
