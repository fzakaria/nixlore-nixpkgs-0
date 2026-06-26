From: "darkone-linux" <darkone-linux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ais-catcher: init at 0.70
Date: Fri, 26 Jun 2026 21:38:54 +0000
Message-ID: <535828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535828
X-GitHub-Login: darkone-linux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `ais-catcher`, a new package: an AIS receiver and decoder for RTL-SDR (and
other SDR) hardware. It decodes AIS from an SDR dongle and can forward NMEA 0183
over UDP (e.g. to Signal K). Here it is built with the RTL-SDR backend, zlib,
OpenSSL, soxr and libsamplerate enabled; proprietary/unneeded SDR backends
(SoapySDR, Airspy, SDRplay, HackRF, …) and the embedded web viewer are disabled.

Homepage: https://github.com/jvde-github/AIS-catcher
License: GPL-3.0-or-later

The intended target is `aarch64-linux` (Raspberry Pi marine setups); it was
built and smoke-tested locally on `x86_64-linux`.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/535828
base-commit: 0474123eca1dabe3d477a903d0c8de0cee768d8f
