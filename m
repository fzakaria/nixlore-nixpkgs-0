From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pagmo2: fix pagmo interface include directory
Date: Sat, 17 Jan 2026 02:46:55 +0000
Message-ID: <480881.c3762544060@nixpkgs.nixlore.dev>
In-Reply-To: <480881@nixpkgs.nixlore.dev>
References: <480881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480881#issuecomment-3762544060
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 480881 -p openturns -p dartsim -p python313Packages.pygmo`
Commit: [`6c5113fd1bd803b4a077f512acfe7989f6322ba9`](https://github.com/NixOS/nixpkgs/commit/6c5113fd1bd803b4a077f512acfe7989f6322ba9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c5113fd1bd803b4a077f512acfe7989f6322ba9..pull/480881/head))
Merge: [`efb7f7ea7a1631f3126c5bb0528a92a787bc250d`](https://github.com/NixOS/nixpkgs/commit/efb7f7ea7a1631f3126c5bb0528a92a787bc250d)

Logs: https://github.com/qbisi/nixpkgs-review-gha/actions/runs/21086830478

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- dartsim
- openturns
- python313Packages.pygmo

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- dartsim
- openturns
- python313Packages.pygmo

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- dartsim
- openturns
- python313Packages.pygmo

---

Error logs: `x86_64-darwin`

dartsim
<pre>  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     &quot;/nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake&quot;

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo-config.cmake:19 (include)
  cmake/DARTFindpagmo.cmake:9 (find_package)
  cmake/DARTMacros.cmake:81 (include)
  dart/optimizer/pagmo/CMakeLists.txt:2 (dart_find_package)

-- Configuring incomplete, errors occurred!</pre>

openturns
<pre>     &quot;/nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/libpagmo.9.0.dylib&quot;

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     &quot;/nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake&quot;

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo-config.cmake:19 (include)
  CMakeLists.txt:365 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pygmo
<pre>     &quot;/nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/libpagmo.9.0.dylib&quot;

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     &quot;/nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake&quot;

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/2m2qhmq3aqxcgmkd7v86sn5dk0l3m9rh-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo-config.cmake:19 (include)
  CMakeLists.txt:134 (find_package)

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- dartsim
- openturns
- python313Packages.pygmo

---

Error logs: `aarch64-darwin`

dartsim
<pre>  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     &quot;/nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake&quot;

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo-config.cmake:19 (include)
  cmake/DARTFindpagmo.cmake:9 (find_package)
  cmake/DARTMacros.cmake:81 (include)
  dart/optimizer/pagmo/CMakeLists.txt:2 (dart_find_package)

-- Configuring incomplete, errors occurred!</pre>

openturns
<pre>     &quot;/nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/libpagmo.9.0.dylib&quot;

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     &quot;/nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake&quot;

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo-config.cmake:19 (include)
  CMakeLists.txt:365 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.pygmo
<pre>     &quot;/nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/libpagmo.9.0.dylib&quot;

  but this file does not exist.  Possible reasons include:

  * The file was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and contained

     &quot;/nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo_export.cmake&quot;

  but not all the files it references.

Call Stack (most recent call first):
  /nix/store/kk4np6s59vakkmns2jmq462vb5zl1can-pagmo2-2.19.1-dev/lib/cmake/pagmo/pagmo-config.cmake:19 (include)
  CMakeLists.txt:134 (find_package)

-- Configuring incomplete, errors occurred!</pre>
