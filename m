From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pywebview: fix, use Qt 6, modernize
Date: Tue, 02 Sep 2025 11:42:50 +0000
Message-ID: <438884.c3244969854@nixpkgs.nixlore.dev>
In-Reply-To: <438884@nixpkgs.nixlore.dev>
References: <438884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438884#issuecomment-3244969854
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 438884`
Commit: `e621b5add5aa1786875dbb8d2d59361937908e4a`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- python312Packages.pywebview
- python312Packages.pywebview.dist
- python313Packages.pywebview
- python313Packages.pywebview.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.pywebview
- python312Packages.pywebview.dist
- python313Packages.pywebview
- python313Packages.pywebview.dist

---

Error logs: `x86_64-darwin`

python312Packages.pywebview
<pre>adding 'webview/platforms/android/jinterface/view.py'
adding 'webview/platforms/android/jinterface/webkit.py'
adding 'pywebview-6.0.dist-info/METADATA'
adding 'pywebview-6.0.dist-info/WHEEL'
adding 'pywebview-6.0.dist-info/entry_points.txt'
adding 'pywebview-6.0.dist-info/top_level.txt'
adding 'pywebview-6.0.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built pywebview-6.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pywebview-6.0-py3-none-any.whl
  - pyobjc-core not installed
  - pyobjc-framework-cocoa not installed
  - pyobjc-framework-quartz not installed
  - pyobjc-framework-webkit not installed
  - pyobjc-framework-security not installed</pre>
