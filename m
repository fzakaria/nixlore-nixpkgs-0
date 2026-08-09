From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ao3downloader: remove explicit pythonImportsCheckHook
Date: Sun, 09 Aug 2026 12:25:32 +0000
Message-ID: <550739.c5231509889@nixpkgs.nixlore.dev>
In-Reply-To: <550739@nixpkgs.nixlore.dev>
References: <550739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550739#issuecomment-5231509889
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550739`
Commit: `af2b83f3f2970cb7bb91279057a99dc640fdd24f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ao3downloader

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---

ao3downloader
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built ao3downloader-2026.7.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ao3downloader-2026.7.0...OK
Repacking wheel as ./ao3downloader-2026.7.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ao3downloader-2026.7.0-py3-none-any.whl
  - cryptography&lt;49 not satisfied by version 49.0.0</pre>
