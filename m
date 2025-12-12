From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update: 1.13.1 -> 1.14.0
Date: Fri, 12 Dec 2025 23:34:06 +0000
Message-ID: <470281.c3648509962@nixpkgs.nixlore.dev>
In-Reply-To: <470281@nixpkgs.nixlore.dev>
References: <470281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470281#issuecomment-3648509962
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470281`
Commit: `4b451575d4a4695ab74cd7fad088e1e65c8309df`

---
### `x86_64-linux`

  :white_check_mark: 23 packages built:

- chirpstack-concentratord
- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- meshlab
- mlv-app
- nix-update
- nix-update.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- sus-compiler
- vclab-nexus
- vclab-nexus.bin
- xosd-xft

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- chirpstack-concentratord
- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- meshlab
- nix-update
- nix-update.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- sus-compiler
- vclab-nexus
- vclab-nexus.bin
- xosd-xft

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 18 packages built:

- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler
- vclab-nexus
- vclab-nexus.bin

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 18 packages built:

- corto
- crush
- gcalcli
- gcalcli.dist
- kcl
- lixPackageSets.git.nix-update
- lixPackageSets.git.nix-update.dist
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_94.nix-update)
- lixPackageSets.latest.nix-update.dist (lixPackageSets.lix_2_94.nix-update.dist)
- lixPackageSets.stable.nix-update (lixPackageSets.lix_2_93.nix-update)
- lixPackageSets.stable.nix-update.dist (lixPackageSets.lix_2_93.nix-update.dist)
- localtunnel
- mdwatch
- nix-update
- nix-update.dist
- sus-compiler
- vclab-nexus
- vclab-nexus.bin

---

Error logs: `x86_64-darwin`

meshlab
<pre>patching file src/external/levmar.cmake
patching file src/external/lib3mf.cmake
patching file src/external/libigl.cmake
patching file src/external/nexus.cmake
patching file src/CMakeLists.txt
patching file src/Config.cmake.in
patching file src/common/CMakeLists.txt
patching file src/meshlabplugins/io_base/CMakeLists.txt
applying patch /nix/store/cr374x9wf7qpfvwkjddf8kpjrmjcc2dh-no-plist.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/meshlab/CMakeLists.txt.orig    2025-10-05 23:04:12.786192073 +0200
|+++ src/meshlab/CMakeLists.txt 2025-10-05 23:04:16.379256637 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>

---

Error logs: `aarch64-darwin`

meshlab
<pre>patching file src/external/levmar.cmake
patching file src/external/lib3mf.cmake
patching file src/external/libigl.cmake
patching file src/external/nexus.cmake
patching file src/CMakeLists.txt
patching file src/Config.cmake.in
patching file src/common/CMakeLists.txt
patching file src/meshlabplugins/io_base/CMakeLists.txt
applying patch /nix/store/cr374x9wf7qpfvwkjddf8kpjrmjcc2dh-no-plist.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/meshlab/CMakeLists.txt.orig    2025-10-05 23:04:12.786192073 +0200
|+++ src/meshlab/CMakeLists.txt 2025-10-05 23:04:16.379256637 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>
