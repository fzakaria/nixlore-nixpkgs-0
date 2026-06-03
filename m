From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/91] home-assistant: 2026.5.4 -> 2026.6.0
Date: Wed, 03 Jun 2026 02:52:55 +0000
Message-ID: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.home-assistant.io/blog/2026/06/03/release-20266/

## Too many rebuilds

Those packages can go into https://github.com/NixOS/nixpkgs/pull/527386.

## Missing component dependencies

We should at least get `matter-ble-proxy`
```
      1       ]; # missing inputs: aioaquarite
      1       ]; # missing inputs: aiocentriconnect
      1       ]; # missing inputs: aioptdevices
      1       ]; # missing inputs: cielo-connect-api
      1       ]; # missing inputs: data-grand-lyon-ha
      1       ]; # missing inputs: esios_api
      1       ]; # missing inputs: guntamatic
      1       ]; # missing inputs: ha-xthings-cloud
      1       ]; # missing inputs: lg-rs232-tv
     19       ]; # missing inputs: matter-ble-proxy
      1       ]; # missing inputs: mitsubishi-comfort
      1       ]; # missing inputs: ouman-eh-800-api
      1       ]; # missing inputs: pajgps-api
      1       ]; # missing inputs: python-aidot
      1       ]; # missing inputs: python-duco-connectivity
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/527384
base-commit: f4b9e30a32d033b35cb876311a5c016056130d32
