From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] treewide: move NIX_CFLAGS_COMPILE into env for structuredAttrs
Date: Sat, 31 Jan 2026 14:36:16 +0000
Message-ID: <485484.c3828636489@nixpkgs.nixlore.dev>
In-Reply-To: <485484@nixpkgs.nixlore.dev>
References: <485484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485484#issuecomment-3828636489
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 485484`
Commit: [`2f8c19ff4c310c71daab55693017bf5057caba3d`](https://github.com/NixOS/nixpkgs/commit/2f8c19ff4c310c71daab55693017bf5057caba3d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f8c19ff4c310c71daab55693017bf5057caba3d..pull/485484/head))
Merge: [`fa28ba381a242810789fd004712a56f19d37f977`](https://github.com/NixOS/nixpkgs/commit/fa28ba381a242810789fd004712a56f19d37f977)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/21544897247

---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- ipscan (angryipscanner)
- biglybt
- dataexplorer
- devede
- devede.dist
- flashrom
- gopro
- hal-hardware-analyzer
- haskellPackages.mplayer-spot
- haskellPackages.mplayer-spot.doc
- hollywood
- krunvm
- libkrun
- libkrun-sev
- libkrun-sev.dev
- libkrun-tdx
- libkrun-tdx.dev
- libkrun.dev
- libkrunfw
- mmh
- mplayer
- muvm
- raspberrypi-eeprom
- rox-filer
- swt
- tuxguitar
- ubootPythonTools.binman
- ubootPythonTools.binman.dist
- vboot-utils
- vcs

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- biglybt
- devede
- devede.dist
- flashrom
- gopro
- hollywood
- mmh
- mplayer
- raspberrypi-eeprom
- rox-filer
- swt
- ubootPythonTools.binman
- ubootPythonTools.binman.dist
- vboot-utils
- vcs

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 3 packages built:

- flashrom
- grafana-alloy
- hal-hardware-analyzer

---
### `aarch64-darwin` (sandbox = false)

  :x: 1 package failed to build:

- biglybt

  :white_check_mark: 3 packages built:

- flashrom
- grafana-alloy
- swt

---

Error logs: `aarch64-darwin`

biglybt
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/80a5lsjwmiiga41wqblmfbdigxn1g97l-GitHub_BiglyBT_unix.tar.gz
source root is biglybt
setting SOURCE_DATE_EPOCH to timestamp 1756877827 of file &quot;biglybt/.install4j/build.uuid&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: glibPreInstallPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
ln: failed to create symbolic link &#x27;./biglybt&#x27;: File exists</pre>
