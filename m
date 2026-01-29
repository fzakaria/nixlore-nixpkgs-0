From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 10:26:54 +0000
Message-ID: <484721.c3816781482@nixpkgs.nixlore.dev>
In-Reply-To: <484721@nixpkgs.nixlore.dev>
References: <484721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484721#issuecomment-3816781482
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484721`
Commit: [`54e10e83c12a54c7c1771de4f3e63eec03cc44e4`](https://github.com/NixOS/nixpkgs/commit/54e10e83c12a54c7c1771de4f3e63eec03cc44e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/54e10e83c12a54c7c1771de4f3e63eec03cc44e4..pull/484721/head))
Merge: [`1a773653d7e82a7caf49c619b94181958b158eb9`](https://github.com/NixOS/nixpkgs/commit/1a773653d7e82a7caf49c619b94181958b158eb9)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21473876581

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qdelay

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qdelay

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qdelay

---

Error logs: `x86_64-darwin`

qdelay
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-14315-869925406/source/build/QDelay_artefacts/Release/VST3/QDelay.vst3
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS/QDelay
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-14315-869925406/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/PkgInfo
[100%] Built target QDelay_VST3
buildPhase completed in 6 minutes 47 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-14315-869925406/source/build/QDelay_artefacts/Release /nix/build/nix-14315-869925406/source/build
install: cannot stat &#x27;Standalone/QDelay&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qdelay

---

Error logs: `aarch64-darwin`

qdelay
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-9135-2477876143/source/build/QDelay_artefacts/Release/VST3/QDelay.vst3
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS/QDelay
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-9135-2477876143/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/PkgInfo
[100%] Built target QDelay_VST3
buildPhase completed in 2 minutes 46 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-9135-2477876143/source/build/QDelay_artefacts/Release /nix/build/nix-9135-2477876143/source/build
install: cannot stat &#x27;Standalone/QDelay&#x27;: No such file or directory</pre>
