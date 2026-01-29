From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] time12: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 10:45:08 +0000
Message-ID: <460099.c3816875808@nixpkgs.nixlore.dev>
In-Reply-To: <460099@nixpkgs.nixlore.dev>
References: <460099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460099#issuecomment-3816875808
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460099`
Commit: [`b8a66e79b97e03ae9ab61c79cad16e4cd857d487`](https://github.com/NixOS/nixpkgs/commit/b8a66e79b97e03ae9ab61c79cad16e4cd857d487) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8a66e79b97e03ae9ab61c79cad16e4cd857d487..pull/460099/head))
Merge: [`e4553d49609ec9c64973e3dd38ad54e5fdc30193`](https://github.com/NixOS/nixpkgs/commit/e4553d49609ec9c64973e3dd38ad54e5fdc30193)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21474074712

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- time12

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- time12

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- time12

---

Error logs: `x86_64-darwin`

time12
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-7476-1108784746/source/build/TIME12_artefacts/Release/VST3/TIME-12.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/MacOS
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/MacOS/TIME-12
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/Resources
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-7476-1108784746/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/PkgInfo
[100%] Built target TIME12_VST3
buildPhase completed in 6 minutes 45 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-7476-1108784746/source/build/TIME12_artefacts/Release /nix/build/nix-7476-1108784746/source/build
install: cannot stat &#x27;Standalone/TIME-12&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- time12

---

Error logs: `aarch64-darwin`

time12
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-5801-46778756/source/build/TIME12_artefacts/Release/VST3/TIME-12.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/MacOS
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/MacOS/TIME-12
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/Resources
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-5801-46778756/.home/Library/Audio/Plug-Ins/VST3/TIME-12.vst3/Contents/PkgInfo
[100%] Built target TIME12_VST3
buildPhase completed in 3 minutes 23 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-5801-46778756/source/build/TIME12_artefacts/Release /nix/build/nix-5801-46778756/source/build
install: cannot stat &#x27;Standalone/TIME-12&#x27;: No such file or directory</pre>
