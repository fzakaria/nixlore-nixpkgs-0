From: "bumbledbees" <bumbledbees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cargo-outdated: add missing buildInputs
Date: Tue, 10 Nov 2026 19:51:35 +0000
Message-ID: <586345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586345
X-GitHub-Login: bumbledbees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cargo-outdated can fail at the end of the build stage if it can't link against libgit2 / sqlite. This is my first pull request in this repo, so please correct me if I'm doing anything wrong here.

## Things done

This commit adds `libgit2` and `sqlite` to buildInputs.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. (note: I tried to run this on my laptop, which encountered out-of-memory errors)
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests]. (I couldn't figure out what to run)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. (I couldn't figure out what to run)
- Nixpkgs Release Notes
  - [ ] ~~Package update: when the change is major or breaking.~~ (N/A)
- NixOS Release Notes
  - [ ] ~~Module addition: when adding a new NixOS module.~~ (N/A)
  - [ ] ~~Module update: when the change is significant. (n/a)~~ (N/A)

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586345
base-commit: 3360ed548594598409d9d743dc1581011a17d76d
