From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llvmPackages_23: 23.1.0 -> 23.1.2
Date: Sun, 13 Sep 2026 22:07:46 +0000
Message-ID: <563016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563016
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://discourse.llvm.org/t/llvm-23-1-1-released/91760
https://discourse.llvm.org/t/lvm-23-1-2-released/91895

failures while building `llvmPackages_23` on x86_64-linux:
- `llvmPackages_23.flang{,-unwrapped,-rt}`: [preexisting](https://hydra.nixos.org/build/345298058), fix at https://github.com/NixOS/nixpkgs/pull/551239
- `llvmPackages_23.lldb`: [preexisting](https://hydra.nixos.org/build/345298092), fix at https://github.com/NixOS/nixpkgs/pull/560655
- `llvmPackages_23.clang-manpages`: [preexisting](https://hydra.nixos.org/build/345298008)
- `llvmPackages_23.lldb-manpages`: [preexisting](https://hydra.nixos.org/build/345298103)
- `llvmPackages_23.llvm-manpages`: [preexisting](https://hydra.nixos.org/build/345298107)
- `llvmPackages_23.openmp`: [preexisting](https://hydra.nixos.org/build/345298115)

thus, no regressions are known.

should probably be backported, but #558187 needs to go first

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/563016
base-commit: 342dd6a52d839cec9073cc87145d9f740f25dccc
