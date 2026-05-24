From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] applgrid: fix Linux build
Date: Sun, 24 May 2026 00:03:14 +0000
Message-ID: <523201.c4526866189@nixpkgs.nixlore.dev>
In-Reply-To: <523201@nixpkgs.nixlore.dev>
References: <523201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523201#issuecomment-4526866189
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523201`
Commit: [`8d8db3b1b723283c065fea87f2ae732a5689dcf6`](https://github.com/NixOS/nixpkgs/commit/8d8db3b1b723283c065fea87f2ae732a5689dcf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d8db3b1b723283c065fea87f2ae732a5689dcf6..pull/523201/head))
Merge: [`4843a8a4014788ab84fc54997efcf8a59e743869`](https://github.com/NixOS/nixpkgs/commit/4843a8a4014788ab84fc54997efcf8a59e743869)

Logs: https://github.com/samestep/nixpkgs-review-gha/actions/runs/26346889783

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- apfelgrid
- applgrid
- xfitter

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- apfelgrid
- applgrid
- xfitter

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 13 packages failed to build:

- apfelgrid
- applgrid
- hepmc3
- ns-3
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- root
- xfitter
- yoda-with-root

---

root
<pre>    &quot;FREETYPE_INCLUDE_DIR_ft2build-NOTFOUND&quot;

CMake Error in /nix/build/nix-12755-1295093621/root-6.40.00/build/CMakeFiles/CMakeScratch/TryCompile-kzm39t/CMakeLists.txt:
  Found relative path while evaluating include directories of &quot;cmTC_3778b&quot;:

    &quot;FREETYPE_INCLUDE_DIR_ft2build-NOTFOUND&quot;

CMake Error at cmake/modules/FindFTGL.cmake:32 (try_compile):
  Failed to generate test project build system.
Call Stack (most recent call first):
  cmake/modules/SearchInstalledSoftware.cmake:134 (_find_package)
  cmake/modules/SearchInstalledSoftware.cmake:774 (find_package)
  CMakeLists.txt:134 (include)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- apfelgrid
- applgrid
- hepmc3
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.root
- python314Packages.hepmc3
- python314Packages.rivet
- python314Packages.root
- root
- xfitter
- yoda-with-root

---

root
<pre>    &quot;FREETYPE_INCLUDE_DIR_ft2build-NOTFOUND&quot;

CMake Error in /nix/build/nix-38304-2721258617/root-6.40.00/build/CMakeFiles/CMakeScratch/TryCompile-j0l58P/CMakeLists.txt:
  Found relative path while evaluating include directories of &quot;cmTC_38753&quot;:

    &quot;FREETYPE_INCLUDE_DIR_ft2build-NOTFOUND&quot;

CMake Error at cmake/modules/FindFTGL.cmake:32 (try_compile):
  Failed to generate test project build system.
Call Stack (most recent call first):
  cmake/modules/SearchInstalledSoftware.cmake:134 (_find_package)
  cmake/modules/SearchInstalledSoftware.cmake:774 (find_package)
  CMakeLists.txt:134 (include)

-- Configuring incomplete, errors occurred!</pre>
