From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rovium: init at 0.4.0
Date: Sun, 09 Nov 2025 15:40:56 +0000
Message-ID: <459872.c3508462640@nixpkgs.nixlore.dev>
In-Reply-To: <459872@nixpkgs.nixlore.dev>
References: <459872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459872#issuecomment-3508462640
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459872`
Commit: [`70e2de64b24fa889a9f5f4ccce9211e1d2844446`](https://github.com/NixOS/nixpkgs/commit/70e2de64b24fa889a9f5f4ccce9211e1d2844446) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70e2de64b24fa889a9f5f4ccce9211e1d2844446..pull/459872/head))
Merge: [`b5fa46215939e64bae056586afdefaed190d2876`](https://github.com/NixOS/nixpkgs/commit/b5fa46215939e64bae056586afdefaed190d2876)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19210632944

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rovium

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rovium

---

Error logs: `aarch64-linux`

rovium
<pre>skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/@serialport/bindings-cpp/prebuilds/linux-arm/@serialport+bindings-cpp.armv6.glibc.node because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/@serialport/bindings-cpp/prebuilds/linux-arm/@serialport+bindings-cpp.armv7.glibc.node because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/@serialport/bindings-cpp/prebuilds/android-arm/@serialport+bindings-cpp.armv7.node because its architecture (ARM) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/cdt-gdb-adapter/build/Release/pty.node because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/cdt-gdb-adapter/build/Release/obj.target/pty.node because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/cdt-gdb-adapter/build/Release/obj.target/node-addon-api/nothing.o because it contains no segment
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/cdt-gdb-adapter/build/Release/obj.target/pty/src/native/pty.o because it contains no segment
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/KylinIdeTeam.kylin-python/extension/pythonFiles/lib/python/debugpy/_vendored/pydevd/_pydevd_bundle/pydevd_cython.cpython-310-x86_64-linux-gnu.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/KylinIdeTeam.kylin-python/extension/pythonFiles/lib/python/debugpy/_vendored/pydevd/pydevd_attach_to_process/attach_linux_amd64.so because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/lib/backend/native/pty.node because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/lib/backend/native/rg because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/lib/backend/native/keytar.node because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/lib/backend/native/keymapping.node because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/lib/backend/native/watcher.node because its architecture (x64) differs from target (AArch64)
skipping /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/lib/backend/native/drivelist.node because its architecture (x64) differs from target (AArch64)
auto-patchelf: 2 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency liblog.so wanted by /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/@serialport/bindings-cpp/prebuilds/android-arm64/@serialport+bindings-cpp.armv8.node
error: auto-patchelf could not satisfy dependency libc++_shared.so wanted by /nix/store/9j4dbw3c31xdhwk5v8b5djn97x62alcd-rovium-0.4.0-beta/opt/Rovium/resources/app/plugins/eclipse-cdt.cdt-gdb-vscode/extension/node_modules/@serialport/bindings-cpp/prebuilds/android-arm64/@serialport+bindings-cpp.armv8.node
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing=&quot;foo.so.1 bar.so etc.so&quot;`.</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
