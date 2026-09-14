From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2024)
Date: Mon, 14 Sep 2026 21:29:50 +0000
Message-ID: <563346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563346
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra error logs:

- [ ] cargo-risczero.aarch64-darwin                           https://hydra.nixos.org/build/345235752
- [ ] cargo-ui.aarch64-darwin                                 https://hydra.nixos.org/build/345235820
- [ ] clfft.aarch64-darwin                                    https://hydra.nixos.org/build/345239028
- [ ] dico.aarch64-darwin                                     https://hydra.nixos.org/build/345242859
- [ ] ghidra-extensions.gnudisassembler.aarch64-darwin        https://hydra.nixos.org/build/345250688
- [ ] git-chain.aarch64-darwin                                https://hydra.nixos.org/build/345250970
- [ ] git-together.aarch64-darwin                             https://hydra.nixos.org/build/345251265
- [ ] handlr-regex.aarch64-darwin                             https://hydra.nixos.org/build/345257821
- [ ] lean.aarch64-darwin                                     https://hydra.nixos.org/build/345289568
- [ ] lean3.aarch64-darwin                                    https://hydra.nixos.org/build/345289575
- [ ] liblbfgs.aarch64-darwin                                 https://hydra.nixos.org/build/345291106
- [ ] loki.aarch64-darwin                                     https://hydra.nixos.org/build/345298361
- [ ] moosefs.aarch64-darwin                                  https://hydra.nixos.org/build/345305831
- [ ] mspds.aarch64-darwin                                    https://hydra.nixos.org/build/345306600
- [ ] mucommander.aarch64-darwin                              https://hydra.nixos.org/build/345306878
- [ ] osrm-backend.aarch64-darwin                             https://hydra.nixos.org/build/345320461
- [ ] prometheus-mikrotik-exporter.aarch64-darwin             https://hydra.nixos.org/build/345339345
- [ ] protoc-gen-js.aarch64-darwin                            https://hydra.nixos.org/build/345339634
- [ ] quaternion.aarch64-darwin                               https://hydra.nixos.org/build/345408056
- [ ] recoll-nox.aarch64-darwin                               https://hydra.nixos.org/build/345408792
- [ ] recoll.aarch64-darwin                                   https://hydra.nixos.org/build/345408791
- [ ] rosie.aarch64-darwin                                    https://hydra.nixos.org/build/345410377
- [ ] rvvm.aarch64-darwin                                     https://hydra.nixos.org/build/345416123
- [ ] sgfutils.aarch64-darwin                                 https://hydra.nixos.org/build/345418785
- [ ] teos-watchtower-plugin.aarch64-darwin                   https://hydra.nixos.org/build/345423636
- [ ] transmission-rss.aarch64-darwin                         https://hydra.nixos.org/build/345431173
- [ ] vgm2x.aarch64-darwin                                    https://hydra.nixos.org/build/345434611
- [ ] xsnow.aarch64-darwin                                    https://hydra.nixos.org/build/345440831
- [ ] zee.aarch64-darwin                                      https://hydra.nixos.org/build/345441868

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
GitHub: https://github.com/NixOS/nixpkgs/pull/563346
base-commit: 1856eb519bab2053efb74dd2e77a7b44957b5530
