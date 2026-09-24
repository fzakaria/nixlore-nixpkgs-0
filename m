From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Thu, 24 Sep 2026 16:35:17 +0000
Message-ID: <566570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566570
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python313Packages.filterpy.aarch64-darwin               https://hydra.nixos.org/build/345348890
python313Packages.graphite-web.aarch64-darwin           https://hydra.nixos.org/build/345350431
python313Packages.hmmlearn.aarch64-darwin               https://hydra.nixos.org/build/345351083
python313Packages.kestra.aarch64-darwin                 https://hydra.nixos.org/build/345353338
python313Packages.monosat.aarch64-darwin                https://hydra.nixos.org/build/345355747
python313Packages.pulsar-client.aarch64-darwin          https://hydra.nixos.org/build/345360179
python313Packages.pyamg.aarch64-darwin                  https://hydra.nixos.org/build/345360513
python313Packages.pysmbc.aarch64-darwin                 https://hydra.nixos.org/build/345363000
python313Packages.pywebview.aarch64-darwin              https://hydra.nixos.org/build/345364847
python313Packages.requirements-detector.aarch64-darwin  https://hydra.nixos.org/build/345365494
## Things done

- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566570
base-commit: 912587fda51125ed119d430e7c505c5c31049b04
