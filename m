From: "freeman94" <freeman94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] sfptpd: init at 3.9.0.1007
Date: Sat, 07 Mar 2026 14:34:20 +0000
Message-ID: <497585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497585
X-GitHub-Login: freeman94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the [Solarflare Enhanced PTP daemon package](https://github.com/Xilinx-CNS/sfptpd). This program has some advantages over the typical `linuxptp` offerings, including working with bonded interfaces and more seamlessly providing system clock synchronization via interoperability with e.g. `ntpd` or `chronyd`.

Further documentation introducing this program can be found here: https://docs.amd.com/r/en-US/ug1602-ptp-user/

Two binaries are available via this package
```
$ ./result/bin/sfptpd --help
2026-03-07 08:25:18.435499: info: Solarflare Enhanced PTP Daemon, version 3.9.0.1007

Usage:  sfptpd -i <interface> [OPTION]
Version: 3.9.0.1007
...

$ ./result/bin/sfptpdctl --help
syntax: sfptpdctl [OPTIONS] COMMAND-STRING*
...
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/497585
base-commit: b199a698c376f0b920ce93c392ac3a433d3c077c
