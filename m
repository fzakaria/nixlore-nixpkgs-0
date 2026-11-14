From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pymediainfo: fix build, modernize
Date: Sat, 14 Nov 2026 10:15:54 +0000
Message-ID: <588048.c6875766824@nixpkgs.nixlore.dev>
In-Reply-To: <588048@nixpkgs.nixlore.dev>
References: <588048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588048#issuecomment-6875766824
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588048`
Commit: `b54c46fc4be8e43b3fd25ec6a1b0a95dcc3ff4e6`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- flexget

  ✅ 7 packages built:

- mpvScripts.autosub
- python313Packages.knowit
- python313Packages.pymediainfo
- python313Packages.subliminal
- python314Packages.knowit
- python314Packages.pymediainfo
- python314Packages.subliminal

---

flexget
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built flexget-3.22.10-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-36145-2020733371/source/dist /nix/var/nix/builds/nix-36145-2020733371/source
Unpacking to: unpacked/flexget-3.22.10...OK
Repacking wheel as ./flexget-3.22.10-py3-none-any.whl...OK
/nix/var/nix/builds/nix-36145-2020733371/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flexget-3.22.10-py3-none-any.whl
  - cryptography not installed</pre>
