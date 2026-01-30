From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qdelay: add build options, add mrtnvgr to maintainers
Date: Fri, 30 Jan 2026 13:43:02 +0000
Message-ID: <484721.c3823830728@nixpkgs.nixlore.dev>
In-Reply-To: <484721@nixpkgs.nixlore.dev>
References: <484721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484721#issuecomment-3823830728
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484721`
Commit: [`e76e3c9a6f91879a7304325af896749f21b80697`](https://github.com/NixOS/nixpkgs/commit/e76e3c9a6f91879a7304325af896749f21b80697) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e76e3c9a6f91879a7304325af896749f21b80697..pull/484721/head))
Merge: [`25ed5d4e7aa7c4840efc9fc08fa238732189f575`](https://github.com/NixOS/nixpkgs/commit/25ed5d4e7aa7c4840efc9fc08fa238732189f575)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21516970815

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
creating /nix/build/nix-9069-1687223468/source/build/QDelay_artefacts/Release/VST3/QDelay.vst3
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS/QDelay
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-9069-1687223468/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/PkgInfo
[100%] Built target QDelay_VST3
buildPhase completed in 6 minutes 22 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-9069-1687223468/source/build/QDelay_artefacts/Release /nix/build/nix-9069-1687223468/source/build
cp: cannot stat &#x27;LV2/QDelay.lv2&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- qdelay

---

Error logs: `aarch64-darwin`

qdelay
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-5423-3884688174/source/build/QDelay_artefacts/Release/VST3/QDelay.vst3
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/MacOS/QDelay
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-5423-3884688174/.home/Library/Audio/Plug-Ins/VST3/QDelay.vst3/Contents/PkgInfo
[100%] Built target QDelay_VST3
buildPhase completed in 2 minutes 33 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-5423-3884688174/source/build/QDelay_artefacts/Release /nix/build/nix-5423-3884688174/source/build
cp: cannot stat &#x27;LV2/QDelay.lv2&#x27;: No such file or directory</pre>
