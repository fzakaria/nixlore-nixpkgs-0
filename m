From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] carla: remove gtk2
Date: Sun, 12 Oct 2025 14:04:12 +0000
Message-ID: <451314.c3394492760@nixpkgs.nixlore.dev>
In-Reply-To: <451314@nixpkgs.nixlore.dev>
References: <451314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451314#issuecomment-3394492760
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451314`
Commit: [`ecc27744a86f53beb2067ac3e1b3bbc7cf482180`](https://github.com/NixOS/nixpkgs/commit/ecc27744a86f53beb2067ac3e1b3bbc7cf482180) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ecc27744a86f53beb2067ac3e1b3bbc7cf482180..pull/451314/head))
Merge: [`18902461a75f3be2d3601b25d973aeaf014d0531`](https://github.com/NixOS/nixpkgs/commit/18902461a75f3be2d3601b25d973aeaf014d0531)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18444714504

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- lmms

  :white_check_mark: 3 packages built:

- carla
- nixpkgs-manual
- zrythm

---

Error logs: `x86_64-linux`

lmms
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/bjpbcr1hlqp0xxcz465a0idbh6mw9jwz-lmms-carla-export.patch
patching file plugins/carlabase/carla.h
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
cmake flags: -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF -DCMAKE_INSTALL_LOCALEDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/share/doc/lmms -DCMAKE_INSTALL_INFODIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/include -DCMAKE_INSTALL_SBINDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2/lib -DCMAKE_POLICY_DEFAULT_CMP0025=NEW -DCMAKE_FIND_FRAMEWORK=LAST -DCMAKE_STRIP=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/strip -DCMAKE_RANLIB=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ranlib -DCMAKE_AR=/nix/store/dmypp1h4ldn0vfk3fi6yfyf5yxp9yz0k-gcc-wrapper-14.3.0/bin/ar -DCMAKE_C_COMPILER=gcc -DCMAKE_CXX_COMPILER=g++ -DCMAKE_INSTALL_PREFIX=/nix/store/fr99vpi4czl8zxiwxahbwdqa4zrx1jcj-lmms-1.2.2 -DWANT_QT5=ON
CMake Error at CMakeLists.txt:1 (CMAKE_MINIMUM_REQUIRED):
  Compatibility with CMake &lt; 3.5 has been removed from CMake.

  Update the VERSION argument &lt;min&gt; value.  Or, use the &lt;min&gt;...&lt;max&gt; syntax
  to tell CMake that the project requires at least &lt;min&gt; but has been updated
  to work with policies introduced by &lt;max&gt; or earlier.

  Or, add -DCMAKE_POLICY_VERSION_MINIMUM=3.5 to try configuring anyway.

-- Configuring incomplete, errors occurred!</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 3 packages built:

- carla
- nixpkgs-manual
- zrythm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nixpkgs-manual
