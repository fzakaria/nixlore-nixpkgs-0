From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-index-unwrapped: 0.1.11 -> 0.1.12
Date: Wed, 02 Dec 2026 23:39:16 +0000
Message-ID: <596853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596853
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nix-index/releases/tag/v0.1.12

- https://github.com/NixOS/nix-index/pull/333#issuecomment-7352165107
```sh
nix-update nix-index-wrapped
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

## [`npb`](https://github.com/samestep/npb/tree/v1.2.2) · 478d40b155e2de77f747b8d8eb6eae6057916b0b → 41dbf2c22160f29097fcd172a172e37590d15c09
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 478d40b155e2de77f747b8d8eb6eae6057916b0b --head 478d40b155e2de77f747b8d8eb6eae6057916b0b --patch 478d40b155e2de77f747b8d8eb6eae6057916b0b...41dbf2c22160f29097fcd172a172e37590d15c09
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 3 packages
- `comma`
- `nix-index-unwrapped`
- `nix-index`

### `aarch64-linux`

✅ → ✅ · 3 packages
- `comma`
- `nix-index-unwrapped`
- `nix-index`

### `aarch64-darwin`

✅ → ✅ · 3 packages
- `comma`
- `nix-index-unwrapped`
- `nix-index`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/596853
base-commit: 478d40b155e2de77f747b8d8eb6eae6057916b0b
