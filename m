From: "andrewzah" <andrewzah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libbtbb: fix build issue related to cmake 4
Date: Tue, 21 Oct 2025 01:55:58 +0000
Message-ID: <454056.c3424367183@nixpkgs.nixlore.dev>
In-Reply-To: <454056@nixpkgs.nixlore.dev>
References: <454056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454056#issuecomment-3424367183
X-GitHub-Login: andrewzah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454056`
Commit: [`e9268628ed381eba538858a6ecc66778ee78aa38`](https://github.com/NixOS/nixpkgs/commit/e9268628ed381eba538858a6ecc66778ee78aa38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9268628ed381eba538858a6ecc66778ee78aa38..pull/454056/head))
Merge: [`1b00a50167fb97f7369b189ffe1c66c1a556f556`](https://github.com/NixOS/nixpkgs/commit/1b00a50167fb97f7369b189ffe1c66c1a556f556)

Logs: https://github.com/andrewzah/nixpkgs-review-gha/actions/runs/18670218764

---
### `x86_64-linux`

  :x: 1 package failed to build:

- ubertooth

  :white_check_mark: 1 package built:

- libbtbb

---

Error logs: `x86_64-linux`

ubertooth
<pre>unpacking source archive /nix/store/g3dddk5llzx2cvavn14gjlxl6q7fw294-source
source root is source/host
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/share/doc/ubertooth_all -DCMAKE_INSTALL_INFODIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/iv3miipb3aamam2kaxa1k489v21sdrjf-ubertooth-2020-12-R1 -DINSTALL_UDEV_RULES=TRUE -DUDEV_RULES_PATH=etc/udev/rules.d -DUDEV_RULES_GROUP=ubertooth
CMake Error at CMakeLists.txt:23 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ubertooth

  :white_check_mark: 1 package built:

- libbtbb

---

Error logs: `aarch64-linux`

ubertooth
<pre>unpacking source archive /nix/store/g3dddk5llzx2cvavn14gjlxl6q7fw294-source
source root is source/host
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/share/doc/ubertooth_all -DCMAKE_INSTALL_INFODIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/include -DCMAKE_INSTALL_SBINDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/frxwlync78r3l94863r2cbnz7ngy273j-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/jj0h2cj9qgpwyd1lg5nvf0zsswz55xy7-ubertooth-2020-12-R1 -DINSTALL_UDEV_RULES=TRUE -DUDEV_RULES_PATH=etc/udev/rules.d -DUDEV_RULES_GROUP=ubertooth
CMake Error at CMakeLists.txt:23 (cmake_minimum_required):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libbtbb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- libbtbb
