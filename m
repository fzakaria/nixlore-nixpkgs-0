From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: 1.0.7 -> 1.0.8
Date: Fri, 30 Jan 2026 01:46:31 +0000
Message-ID: <485203.c3821320370@nixpkgs.nixlore.dev>
In-Reply-To: <485203@nixpkgs.nixlore.dev>
References: <485203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485203#issuecomment-3821320370
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485203`
Commit: [`8df71f9473e27dd2b65faaad20311acc0766af02`](https://github.com/NixOS/nixpkgs/commit/8df71f9473e27dd2b65faaad20311acc0766af02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8df71f9473e27dd2b65faaad20311acc0766af02..pull/485203/head))
Merge: [`847ed5a37ade602c95cd63fd057f50a40c0caffe`](https://github.com/NixOS/nixpkgs/commit/847ed5a37ade602c95cd63fd057f50a40c0caffe)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21501054715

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
<pre>-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-8931-4012942822/source/build/QDelay_artefacts/Release/VST3/QDelay.vst3
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS/QDelay
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-8931-4012942822/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/PkgInfo
[100%] Built target QDelay_VST3
buildPhase completed in 5 minutes 13 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;QDelay_artefacts/Release/LV2/QDelay.lv2&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qdelay

---

Error logs: `aarch64-darwin`

qdelay
<pre>-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-5086-1781300825/source/build/QDelay_artefacts/Release/VST3/QDelay.vst3
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS/QDelay
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-5086-1781300825/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/PkgInfo
[100%] Built target QDelay_VST3
buildPhase completed in 3 minutes 11 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
cp: cannot stat &#x27;QDelay_artefacts/Release/LV2/QDelay.lv2&#x27;: No such file or directory</pre>
