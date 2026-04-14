From: "leuflatworm" <leuflatworm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos/plasma6-mobile: add module
Date: Tue, 14 Apr 2026 17:12:07 +0000
Message-ID: <510025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510025
X-GitHub-Login: leuflatworm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

Adds a NixOS module for Plasma Mobile 6. Addresses #432702 and
supersedes the stalled #459790 (which targeted Plasma Mobile 6.5.x
and hit the maliit-keyboard incompatibility; upstream resolved most
of that between 6.5.5 and 6.6.4, leaving only an FHS path prefix to
patch).

## Testing

Tested on a Panasonic TOUGHBOOK FZ-G2 (touchscreen tablet) running
NixOS unstable. Verified: shell starts, on-screen keyboard appears
automatically on first boot, Bluetooth / WiFi / auto-rotate work.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [[NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests)] in [[nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests)].
  - [ ] [[Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)] at `passthru.tests`.
  - [ ] Tests in [[lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests)] or [[pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [[nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [[CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)], [[pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md)], [[maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md)] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510025
base-commit: f30d0c1543f8071b337ba3bb8956dc5f6ed16e16
