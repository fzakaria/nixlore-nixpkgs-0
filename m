From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wasm-language-tools: 0.11.0 -> 0.12.0
Date: Thu, 05 Nov 2026 23:34:06 +0000
Message-ID: <583819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583819
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auto-updates on this package were broken by #562940. Now that there's a new release, we can restore auto-updates so they now work again:
```sh
nix-update wasm-language-tools --use-update-script
```
https://github.com/user-attachments/assets/0cd0243f-0a8e-4f7c-884b-f1c64c2130b9

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

## [`npb`](https://github.com/samestep/npb/tree/v1.2.1) · b82aed116654e527ac14aeb5e2e1825e452b5ec3 → 101a863a9980ade51a9bb2bce35bf1c9cf9c9b4c

Expand this for a reproducible command.
```sh
npb --base b82aed116654e527ac14aeb5e2e1825e452b5ec3 --head b82aed116654e527ac14aeb5e2e1825e452b5ec3 --patch b82aed116654e527ac14aeb5e2e1825e452b5ec3...101a863a9980ade51a9bb2bce35bf1c9cf9c9b4c -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 2 packages
- `vscode-extensions.gplane.wasm-language-tools`
- `wasm-language-tools`

### `aarch64-linux`

✅ → ✅ · 2 packages
- `vscode-extensions.gplane.wasm-language-tools`
- `wasm-language-tools`

### `aarch64-darwin`

✅ → ✅ · 2 packages
- `vscode-extensions.gplane.wasm-language-tools`
- `wasm-language-tools`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583819
base-commit: b82aed116654e527ac14aeb5e2e1825e452b5ec3
