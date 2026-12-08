From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] npb: 1.2.2 -> 1.3.0
Date: Tue, 08 Dec 2026 03:13:08 +0000
Message-ID: <599056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599056
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/samestep/npb/blob/v1.3.0/CHANGELOG.md

The `aws-lc` addition is necessitated by samestep/npb@d8da4be29ea06c8cea5156546ac66ab892315a77.

To test:
```sh
nix run nixpkgs/530e6dbcb9ebec5102dc9410d5c625e6e456b7b0#npb -- --pr 599056
```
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

## [`npb`](https://github.com/samestep/npb/tree/v1.3.0) · 26e815041eb6ba3dc395581ba216a30bd485a448 → 530e6dbcb9ebec5102dc9410d5c625e6e456b7b0
```sh
npb -s x86_64-linux -s aarch64-linux -s aarch64-darwin --base 26e815041eb6ba3dc395581ba216a30bd485a448 --head d313b3f63dff758aa2abda6506f13126c7760c91 --patch d313b3f63dff758aa2abda6506f13126c7760c91...530e6dbcb9ebec5102dc9410d5c625e6e456b7b0
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 1 package
- `npb`

### `aarch64-linux`

✅ → ✅ · 1 package
- `npb`

### `aarch64-darwin`

✅ → ✅ · 1 package
- `npb`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599056
base-commit: 26e815041eb6ba3dc395581ba216a30bd485a448
