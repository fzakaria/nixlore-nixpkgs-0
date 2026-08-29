From: "iJustLeyxo" <iJustLeyxo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 18:34:59 +0000
Message-ID: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780
X-GitHub-Login: iJustLeyxo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_This is my first contribution to nixpkgs. I kindly thank you for taking the time to review my pr and nix code. Please make sure to tell me in case you find any issues (no matter how small) — I am sure there will be a few._

Digilent WaveForms is a software used to interface with Digilent test and measurement equipment for electrical analysis. While WaveForms provides the gui, it depends on the Digilent Adept runtime for communication with the device via usb. Both are unfree software. Digilents "Analog Discovery" devices are very popular, especially among hobbyists and electrical engineers in hardware development and testing roles.

I am willing to maintain the packages for the forseeable future.
I can only test on x86_64-linux with the one Digilent device I own so the testing I can do is limited.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/557780
base-commit: bc29f6c1b85d66262fadc6a37d52c0f6216afe39
