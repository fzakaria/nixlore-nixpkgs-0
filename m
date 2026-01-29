From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gate12: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 10:35:32 +0000
Message-ID: <460260.c3816825053@nixpkgs.nixlore.dev>
In-Reply-To: <460260@nixpkgs.nixlore.dev>
References: <460260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460260#issuecomment-3816825053
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460260`
Commit: [`fc86436b6bf2a9944a3e2140bc703d1b68a90084`](https://github.com/NixOS/nixpkgs/commit/fc86436b6bf2a9944a3e2140bc703d1b68a90084) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc86436b6bf2a9944a3e2140bc703d1b68a90084..pull/460260/head))
Merge: [`df47d131e4c28cb3073e57b507869f9540b2a4fb`](https://github.com/NixOS/nixpkgs/commit/df47d131e4c28cb3073e57b507869f9540b2a4fb)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21473936091

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gate12

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gate12

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gate12

---

Error logs: `x86_64-darwin`

gate12
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-7053-4200736859/source/build/GATE12_artefacts/Release/VST3/GATE-12.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/MacOS
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/MacOS/GATE-12
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/Resources
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-7053-4200736859/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/PkgInfo
[100%] Built target GATE12_VST3
buildPhase completed in 6 minutes 47 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-7053-4200736859/source/build/GATE12_artefacts/Release /nix/build/nix-7053-4200736859/source/build
install: cannot stat &#x27;Standalone/GATE-12&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gate12

---

Error logs: `aarch64-darwin`

gate12
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-7029-167707560/source/build/GATE12_artefacts/Release/VST3/GATE-12.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/MacOS
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/MacOS/GATE-12
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/Resources
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-7029-167707560/.home/Library/Audio/Plug-Ins/VST3/GATE-12.vst3/Contents/PkgInfo
[100%] Built target GATE12_VST3
buildPhase completed in 3 minutes 2 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-7029-167707560/source/build/GATE12_artefacts/Release /nix/build/nix-7029-167707560/source/build
install: cannot stat &#x27;Standalone/GATE-12&#x27;: No such file or directory</pre>
