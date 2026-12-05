From: "jzbz" <jzbz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] gflex: init at 0.4.1
Date: Sat, 05 Dec 2026 09:20:29 +0000
Message-ID: <597861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597861
X-GitHub-Login: jzbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [gflex](https://github.com/jzbz/gflex) 0.4.1, a Linux CLI for programming Werewolf VFLEX USB-C PD adapters over USB-MIDI, along with a maintainer entry for `jzbz`.

Builds statically (`CGO_ENABLED=0`), installs the udev rule to `lib/udev/rules.d/70-gflex.rules`, and generates bash, fish, and zsh completions. All 11 Go test packages and `versionCheckHook` pass in the sandbox, and `gflex voltage set 12V --dry-run` matches the expected frame vector. Untested on `aarch64-linux` and on real hardware from the Nix build.

Disclosure per the automation/AI policy: an LLM assistant helped draft `package.nix`; the derivation was reviewed, built, formatted with `nixfmt`, and tested on an x86_64 Linux system.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/597861
base-commit: 4e6056e4f36c849df89b9f047d9ec21629ff11d5
