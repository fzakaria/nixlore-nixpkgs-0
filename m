From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] bitwarden-cli: 2025.5.0 -> 2025.9.0
Date: Thu, 16 Oct 2025 19:07:02 +0000
Message-ID: <452659.c3412476781@nixpkgs.nixlore.dev>
In-Reply-To: <452659@nixpkgs.nixlore.dev>
References: <452659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452659#issuecomment-3412476781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 452659`
Commit: `eef4c62a2fe9228cff2274633fac5701a49ea47d`

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bitwarden-cli

  :white_check_mark: 2 packages built:

- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- bitwarden-cli

  :white_check_mark: 1 package built:

- tests.devShellTools.unstructuredDerivationInputEnv

---

Error logs: `aarch64-linux`

bitwarden-cli
<pre>shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/bufferutil/build/Release/obj.target/bufferutil.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/bufferutil/build/Release/bufferutil.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/utf-8-validate/build/Release/obj.target/validation/src/validation.o
patchelf: wrong ELF type
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/utf-8-validate/build/Release/obj.target/validation/deps/is_utf8/src/is_utf8.o
patchelf: wrong ELF type
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/utf-8-validate/build/Release/obj.target/validation.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/utf-8-validate/build/Release/validation.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/@unrs/resolver-binding-linux-arm64-musl/resolver.linux-arm64-musl.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/@unrs/resolver-binding-linux-arm64-gnu/resolver.linux-arm64-gnu.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/@nx/nx-linux-arm64-musl/nx.linux-arm64-musl.node
shrinking /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/lib/node_modules/@bitwarden/clients/node_modules/@nx/nx-linux-arm64-gnu/nx.linux-arm64-gnu.node
checking for references to /build/ in /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0...
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patching script interpreter paths in /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0
Running phase: installCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/8vmwm5ysjvmlf9x39fslxiwpik2x34l7-bitwarden-cli-2025.9.0/bin/bitwarden-cli was not found, or is not an executable</pre>

---

Error logs: `aarch64-darwin`

bitwarden-cli
<pre>webpack 5.99.7 compiled successfully in 9913 ms
Finished npmBuildHook
Running phase: installPhase
Executing npmInstallHook

changed 1 package, and audited 2835 packages in 4s

486 packages are looking for funding
  run `npm fund` for details

found 0 vulnerabilities
Could not find dir, &quot;/nix/var/nix/builds/nix-2531-3870181696/Library/Application Support/Bitwarden CLI&quot;; creating it instead.
Could not find data file, &quot;/nix/var/nix/builds/nix-2531-3870181696/Library/Application Support/Bitwarden CLI/data.json&quot;; creating it instead.
Finished npmInstallHook
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-2531-3870181696/ in /nix/store/s2pqk8h7q2yy2w57g8vas9wqlmx72vhr-bitwarden-cli-2025.9.0...
patching script interpreter paths in /nix/store/s2pqk8h7q2yy2w57g8vas9wqlmx72vhr-bitwarden-cli-2025.9.0
Running phase: installCheckPhase
Executing versionCheckPhase
versionCheckHook: /nix/store/s2pqk8h7q2yy2w57g8vas9wqlmx72vhr-bitwarden-cli-2025.9.0/bin/bitwarden-cli was not found, or is not an executable</pre>
