From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] canboat: init at 6.2.2
Date: Fri, 26 Jun 2026 22:49:46 +0000
Message-ID: <535847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535847
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `canboat`, a new package: an NMEA 2000 / CAN analysis and conversion
toolkit (`analyzer`, `n2kd`, `replay`, `actisense-serial`, `ikonvert-serial`,
`socketcan-writer`, …). It decodes an NMEA 2000 bus into human-readable text or
JSON and bridges SocketCAN / Actisense / iKonvert gateways — the CLI companion
to `can-utils` for marine NMEA 2000 networks.

Homepage: https://github.com/canboat/canboat
License: Apache-2.0

Built on `x86_64-linux` (native) and `aarch64-linux` (the intended Raspberry Pi
target, built via QEMU user-mode emulation); both produce the expected aarch64
ELF binaries. Binaries smoke-tested on `x86_64-linux`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux (via QEMU emulation)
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

Disclosure: the packaging was drafted with AI assistance and reviewed,
built and tested by the maintainer, who takes responsibility for the change.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535847
base-commit: d6d02feee3f04b50845bc743b58d3b88cd173e5f
