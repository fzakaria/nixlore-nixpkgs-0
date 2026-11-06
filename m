From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: update all
Date: Fri, 06 Nov 2026 15:52:48 +0000
Message-ID: <575982.c6689063733@nixpkgs.nixlore.dev>
In-Reply-To: <575982@nixpkgs.nixlore.dev>
References: <575982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575982#issuecomment-6689063733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 575982 --skip-package update-python-libraries --skip-package-regex ^tests\.pkg-config\.defaultPkgConfigPackages\..*`
Commit: `08b0e3ef617b3768626171de32c569a6335f8dc8`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- pinnacle
- pokemmo
- python313Packages.glueviz
- python314Packages.glueviz
- immersed

  ✅ 58 packages built:

- athas
- ayatana-indicator-sound
- ayatana-indicator-power
- concord-tui
- ayatana-indicator-bluetooth
- libayatana-common
- ayatana-indicator-display
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-url-dispatcher
- ayatana-indicator-session
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri-qt6.morph-browser
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-camera-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- ayatana-indicator-datetime
- lomiri.lomiri-push-qml
- lomiri.lomiri-music-app
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.lomiri
- mesa
- mesa-libclc
- lomiri.teleports
- mir
- miracle-wm
- lomiri.lomiri-session
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- miriway
- openscad-unstable
- pocl
- python313Packages.echo
- python313Packages.pyopencl
- python313Packages.reikna
- python314Packages.echo
- python314Packages.pyopencl
- lomiri.lomiri-docviewer-app
- python314Packages.reikna
- python314Packages.pyrender
- spirv-llvm-translator
- python313Packages.pyrender
- sasview
- mesa_i686 (driversi686Linux.mesa)

---

python313Packages.glueviz
<pre>Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: glue
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /build/matplotlib-yf1j13tj because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Running phase: pythonMetadataCheckPhase
Executing pythonMetadataCheckPhase
No package metadata was found for glueviz
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.

error: build failed: Cannot build &#x27;/nix/store/058qswzjfhqcnk3iddgdjfn5vrhppmvp-python3.13-glueviz-1.27.0.drv&#x27;.
Reason: builder failed with exit code 1.
Output paths:
  /nix/store/064g0kf1b9qzqbgq6253711xzk6zqgwx-python3.13-glueviz-1.27.0
  /nix/store/m3xnidydgqcsaafw2v08594k35g4qzgr-python3.13-glueviz-1.27.0-dist
For full logs, run:
  nix log /nix/store/058qswzjfhqcnk3iddgdjfn5vrhppmvp-python3.13-glueviz-1.27.0.drv</pre>

python314Packages.glueviz
<pre>wrapping `/nix/store/h403iidk0dssrr15v7qykgnknl9yq4pi-python3.14-glueviz-1.27.0/bin/glue-config&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonCatchConflictsPhase&quot;}
Running phase: pythonRemoveBinBytecodePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRemoveBinBytecodePhase&quot;}
Running phase: pythonImportsCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonImportsCheckPhase&quot;}
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: glue
mkdir -p failed for path /homeless-shelter/.config/matplotlib: [Errno 13] Permission denied: &#x27;/homeless-shelter&#x27;
Matplotlib created a temporary cache directory at /build/matplotlib-lmmi_i6k because there was an issue with the default path (/homeless-shelter/.config/matplotlib); it is highly recommended to set the MPLCONFIGDIR environment variable to a writable directory, in particular to speed up the import of Matplotlib and to better support multiprocessing.
Running phase: pythonMetadataCheckPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonMetadataCheckPhase&quot;}
Executing pythonMetadataCheckPhase
No package metadata was found for glueviz
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>
