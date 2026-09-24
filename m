From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] treewide: mark as broken on darwin (last successful Hydra build 2025)
Date: Thu, 24 Sep 2026 15:43:03 +0000
Message-ID: <566550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566550
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ristate.aarch64-darwin                                  https://hydra.nixos.org/build/345409550
rsop.aarch64-darwin                                     https://hydra.nixos.org/build/345410590
snpeff.aarch64-darwin                                   https://hydra.nixos.org/build/345420119
sweethome3d.application.aarch64-darwin                  https://hydra.nixos.org/build/345422361
task-master-ai.aarch64-darwin                           https://hydra.nixos.org/build/345423038
ucode.aarch64-darwin                                    https://hydra.nixos.org/build/345433095
unshieldv3.aarch64-darwin                               https://hydra.nixos.org/build/345433719
varnish.aarch64-darwin                                  https://hydra.nixos.org/build/345434292
vcdimager.aarch64-darwin                                https://hydra.nixos.org/build/345434381
vixl.aarch64-darwin                                     https://hydra.nixos.org/build/345436173
wownero.aarch64-darwin                                  https://hydra.nixos.org/build/345439489
xstow.aarch64-darwin                                    https://hydra.nixos.org/build/345441391
zf.aarch64-darwin                                       https://hydra.nixos.org/build/345442013
zigfetch.aarch64-darwin                                 https://hydra.nixos.org/build/345442096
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
GitHub: https://github.com/NixOS/nixpkgs/pull/566550
base-commit: 079d2b0afb22314dca63f94ac6b1d1032aa45d8b
