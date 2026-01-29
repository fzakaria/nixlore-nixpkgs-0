From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filtr: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 10:54:29 +0000
Message-ID: <460273.c3816914324@nixpkgs.nixlore.dev>
In-Reply-To: <460273@nixpkgs.nixlore.dev>
References: <460273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460273#issuecomment-3816914324
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460273`
Commit: [`b5868f56c0d951ba1d3730ac43b6d7f066d962a4`](https://github.com/NixOS/nixpkgs/commit/b5868f56c0d951ba1d3730ac43b6d7f066d962a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b5868f56c0d951ba1d3730ac43b6d7f066d962a4..pull/460273/head))
Merge: [`38970e846421d68264da0ca5cfb825d956657948`](https://github.com/NixOS/nixpkgs/commit/38970e846421d68264da0ca5cfb825d956657948)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21474096706

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filtr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filtr

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- filtr

---

Error logs: `x86_64-darwin`

filtr
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-9169-1472394111/source/build/FILTR_artefacts/Release/VST3/FILT-R.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/MacOS
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/MacOS/FILT-R
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/Resources
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-9169-1472394111/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/PkgInfo
[100%] Built target FILTR_VST3
buildPhase completed in 6 minutes 17 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-9169-1472394111/source/build/FILTR_artefacts/Release /nix/build/nix-9169-1472394111/source/build
install: cannot stat &#x27;Standalone/FILT-R&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- filtr

---

Error logs: `aarch64-darwin`

filtr
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-21681-2921007281/source/build/FILTR_artefacts/Release/VST3/FILT-R.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/MacOS
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/MacOS/FILT-R
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/Resources
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-21681-2921007281/.home/Library/Audio/Plug-Ins/VST3/FILT-R.vst3/Contents/PkgInfo
[100%] Built target FILTR_VST3
buildPhase completed in 3 minutes 20 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-21681-2921007281/source/build/FILTR_artefacts/Release /nix/build/nix-21681-2921007281/source/build
install: cannot stat &#x27;Standalone/FILT-R&#x27;: No such file or directory</pre>
