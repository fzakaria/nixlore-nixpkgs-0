From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Thu, 24 Sep 2026 13:49:29 +0000
Message-ID: <566517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566517
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libui-ng.aarch64-darwin                                 https://hydra.nixos.org/build/345292803
libui.aarch64-darwin                                    https://hydra.nixos.org/build/345292798
linuxkit.aarch64-darwin                                 https://hydra.nixos.org/build/345296724
live555.aarch64-darwin                                  https://hydra.nixos.org/build/345296843
lttoolbox.aarch64-darwin                                https://hydra.nixos.org/build/345298747
maiko.aarch64-darwin                                    https://hydra.nixos.org/build/345303168
micronucleus.aarch64-darwin                             https://hydra.nixos.org/build/345304854
mlton20210117.aarch64-darwin                            https://hydra.nixos.org/build/345305452
mplayer.aarch64-darwin                                  https://hydra.nixos.org/build/345306244
neverest.aarch64-darwin                                 https://hydra.nixos.org/build/345308215
nihstro.aarch64-darwin                                  https://hydra.nixos.org/build/345308447
nodehun.aarch64-darwin                                  https://hydra.nixos.org/build/345309587
obitools3.aarch64-darwin                                https://hydra.nixos.org/build/345310469
openpa.aarch64-darwin                                   https://hydra.nixos.org/build/345319789
pmars-x11.aarch64-darwin                                https://hydra.nixos.org/build/345336918
podofo.aarch64-darwin                                   https://hydra.nixos.org/build/345337052
polkadot.aarch64-darwin                                 https://hydra.nixos.org/build/345337146
puredata.aarch64-darwin                                 https://hydra.nixos.org/build/345340092
qgrep.aarch64-darwin                                    https://hydra.nixos.org/build/345407229
ratpoints.aarch64-darwin                                https://hydra.nixos.org/build/345408529
rethinkdb.aarch64-darwin                                https://hydra.nixos.org/build/345409269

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
GitHub: https://github.com/NixOS/nixpkgs/pull/566517
base-commit: 16cb7bbf72bfa4ae82508afca67e46b97cd6fc03
