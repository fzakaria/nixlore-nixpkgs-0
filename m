From: "jalr" <jalr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] esphome: 2026.10.2 -> 2026.11.0
Date: Wed, 18 Nov 2026 19:20:20 +0000
Message-ID: <590030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590030
X-GitHub-Login: jalr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update esphome to 2026.11.0.

Upstream now requires paho-mqtt 2.x, so this PR also adds `python3Packages.paho-mqtt_2` (2.2.0) and switches the esphome Python override from `paho-mqtt_1` to `paho-mqtt_2`. `paho-mqtt_1` is left untouched for other consumers.

Changes:
- `python3Packages.paho-mqtt_2`: init at 2.2.0
- `esphome`: 2026.10.2 -> 2026.11.0
- `esphome`: bump the `setuptools` pin in `postPatch` (84.0.0 -> 84.2.1)

Changelogs:
- esphome: https://github.com/esphome/esphome/releases/tag/2026.11.0
- paho-mqtt: https://github.com/eclipse-paho/paho.mqtt.python/blob/v2.2.0/ChangeLog.txt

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
GitHub: https://github.com/NixOS/nixpkgs/pull/590030
base-commit: 963b6e09d25008706e2059dd4f45e398a464de3e
