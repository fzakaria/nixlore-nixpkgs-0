From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: 4.49.2 -> 4.50.1
Date: Sun, 14 Dec 2025 14:44:12 +0000
Message-ID: <470721.c3651276979@nixpkgs.nixlore.dev>
In-Reply-To: <470721@nixpkgs.nixlore.dev>
References: <470721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470721#issuecomment-3651276979
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470721`
Commit: [`1611bb103585c1331f5ee1fd1b39b53bc0e6a64d`](https://github.com/NixOS/nixpkgs/commit/1611bb103585c1331f5ee1fd1b39b53bc0e6a64d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1611bb103585c1331f5ee1fd1b39b53bc0e6a64d..pull/470721/head))
Merge: [`4009b2f89595986d0a3ecbc7e31675343dc55bbd`](https://github.com/NixOS/nixpkgs/commit/4009b2f89595986d0a3ecbc7e31675343dc55bbd)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20208590405

---
### `x86_64-linux`

  :x: 1 package failed to build:

- dorion

  :white_check_mark: 10 packages built:

- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- k3s (k3s_1_34)
- k3s_1_32
- k3s_1_33
- kata-runtime
- kubernetes-helmPlugins.helm-unittest
- renovate
- yq-go

---

Error logs: `x86_64-linux`

dorion
<pre>/build/source/src-tauri /build/source/src-tauri/extension_webkit
/build/source/src-tauri/extension_webkit
Installing dependencies
? The modules directory at &quot;/build/source/node_modules&quot; will be removed and reinstalled from scratch. Proceed? (Y/n) ‣ truePatching scripts
patching script interpreter paths in
No arguments supplied to patchShebangs
Finished pnpmConfigHook
configurePhase completed in 41 seconds
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/2] Building CXX object CMakeFiles/extension.dir/main.cpp.o
[2/2] Linking CXX shared library libextension.so
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 4 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.8.5) : @tauri-apps/api (v2.0.0)</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- dorion

  :white_check_mark: 10 packages built:

- ente-auth
- ente-auth.debug
- ente-auth.pubcache
- k3s (k3s_1_34)
- k3s_1_32
- k3s_1_33
- kata-runtime
- kubernetes-helmPlugins.helm-unittest
- renovate
- yq-go

---

Error logs: `aarch64-linux`

dorion
<pre>Configuring pnpm store
/build/source/src-tauri /build/source/src-tauri/extension_webkit
/build/source/src-tauri/extension_webkit
Installing dependencies
? The modules directory at &quot;/build/source/node_modules&quot; will be removed and reinstalled from scratch. Proceed? (Y/n) ‣ truePatching scripts
patching script interpreter paths in
No arguments supplied to patchShebangs
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j4
[1/2] Building CXX object CMakeFiles/extension.dir/main.cpp.o
[2/2] Linking CXX shared library libextension.so
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 4 --target aarch64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target aarch64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.8.5) : @tauri-apps/api (v2.0.0)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- kubernetes-helmPlugins.helm-unittest
- renovate
- yq-go

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- kubernetes-helmPlugins.helm-unittest
- renovate
- yq-go
