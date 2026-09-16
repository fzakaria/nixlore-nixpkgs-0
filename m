From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Wed, 16 Sep 2026 00:12:38 +0000
Message-ID: <563737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563737
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Hydra error logs:

cegui.aarch64-darwin                                    https://hydra.nixos.org/build/345236314
db-rest.aarch64-darwin                                  https://hydra.nixos.org/build/345242155
dl-librescore.aarch64-darwin                            https://hydra.nixos.org/build/345243288
driftnet.aarch64-darwin                                 https://hydra.nixos.org/build/345244548
epgstation.aarch64-darwin                               https://hydra.nixos.org/build/345246096
excalidraw_export.aarch64-darwin                        https://hydra.nixos.org/build/345246437
factoriolab.aarch64-darwin                              https://hydra.nixos.org/build/345246715
fleng.aarch64-darwin                                    https://hydra.nixos.org/build/345248059
fluent-bit.aarch64-darwin                               https://hydra.nixos.org/build/345248204
fmt_10.aarch64-darwin                                   https://hydra.nixos.org/build/345248354
fmt_9.aarch64-darwin                                    https://hydra.nixos.org/build/345248366
gitlab-elasticsearch-indexer.aarch64-darwin             https://hydra.nixos.org/build/345251448
gossip.aarch64-darwin                                   https://hydra.nixos.org/build/345256208
guile-git.aarch64-darwin                                https://hydra.nixos.org/build/345257430
hsd.aarch64-darwin                                      https://hydra.nixos.org/build/345281737
imageworsener.aarch64-darwin                            https://hydra.nixos.org/build/345283862
inspircd.aarch64-darwin                                 https://hydra.nixos.org/build/345284309
kanagawa-icon-theme.aarch64-darwin                      https://hydra.nixos.org/build/345286356
kore.aarch64-darwin                                     https://hydra.nixos.org/build/345288608
kubectl-kcl.aarch64-darwin                              https://hydra.nixos.org/build/345288887
libcork.aarch64-darwin                                  https://hydra.nixos.org/build/345290241
libcutl.aarch64-darwin                                  https://hydra.nixos.org/build/345290312
libe-book.aarch64-darwin                                https://hydra.nixos.org/build/345290456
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
GitHub: https://github.com/NixOS/nixpkgs/pull/563737
base-commit: c09b04daafa93059cb87c1a479ccd2e4977cafad
