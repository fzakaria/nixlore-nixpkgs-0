From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: add build options, add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 10:23:41 +0000
Message-ID: <460283.c3816766338@nixpkgs.nixlore.dev>
In-Reply-To: <460283@nixpkgs.nixlore.dev>
References: <460283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460283#issuecomment-3816766338
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460283`
Commit: [`df49570cf80556026c0ad2af0da36292d7401c2e`](https://github.com/NixOS/nixpkgs/commit/df49570cf80556026c0ad2af0da36292d7401c2e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df49570cf80556026c0ad2af0da36292d7401c2e..pull/460283/head))
Merge: [`ab1d567ebb2ccaa58d00358332993b3fd7f83c00`](https://github.com/NixOS/nixpkgs/commit/ab1d567ebb2ccaa58d00358332993b3fd7f83c00)

Logs: https://github.com/magnetophon/nixpkgs-review-gha/actions/runs/21473911145

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- reevr

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- reevr

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- reevr

---

Error logs: `x86_64-darwin`

reevr
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-26268-3080683840/source/build/REEVR_artefacts/Release/VST3/REEV-R.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/MacOS
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/MacOS/REEV-R
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/Resources
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-26268-3080683840/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/PkgInfo
[100%] Built target REEVR_VST3
buildPhase completed in 5 minutes 42 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-26268-3080683840/source/build/REEVR_artefacts/Release /nix/build/nix-26268-3080683840/source/build
install: cannot stat &#x27;Standalone/REEV-R&#x27;: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- reevr

---

Error logs: `aarch64-darwin`

reevr
<pre>error: tool &#x27;codesign&#x27; not found
removing moduleinfo.json
creating /nix/build/nix-10642-110377860/source/build/REEVR_artefacts/Release/VST3/REEV-R.vst3/Contents/Resources/moduleinfo.json
error: tool &#x27;codesign&#x27; not found
-- Replacing invalid signature with ad-hoc signature
error: tool &#x27;codesign&#x27; not found
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/MacOS
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/MacOS/REEV-R
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/Resources
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/Resources/moduleinfo.json
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/Info.plist
-- Installing: /nix/build/nix-10642-110377860/.home/Library/Audio/Plug-Ins/VST3/REEV-R.vst3/Contents/PkgInfo
[100%] Built target REEVR_VST3
buildPhase completed in 5 minutes 48 seconds
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
/nix/build/nix-10642-110377860/source/build/REEVR_artefacts/Release /nix/build/nix-10642-110377860/source/build
install: cannot stat &#x27;Standalone/REEV-R&#x27;: No such file or directory</pre>
