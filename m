From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maintainers: remove matteopacini
Date: Sun, 08 Nov 2026 22:05:54 +0000
Message-ID: <585140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585140
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer have the free time I used to have for maintaining packages, so I'm stepping down as a maintainer. I'll keep using Nix and NixOS every day, and I'm grateful to everyone I've worked with here. Thank you for the reviews, the patience and the help over the years.

This removes me from `maintainer-list.nix` and from every package and test that references me.

### Packages left without a maintainer

These had me as the sole maintainer and are now orphaned. If you use any of them, please consider adopting them:

- `dedup-darwin`
- `dvdisaster`
- `easyaudiosync`
- `easytag`
- `home-assistant-custom-components.octopus_energy`
- `keycastr`
- `loopwm`
- `needle`
- `opencommit`
- `opensupaplex`
- `protoc-gen-swift`
- `realm-studio`
- `shipwright`
- `swiftbar`
- `sysmenu`
- `video2x`
- `vscode-extensions.augment.vscode-augment`
- `vscode-extensions.saoudrizwan.claude-dev`
- `nixosTests.nzbhydra2`

### Packages that still have other maintainers

cc'ing the remaining maintainers so you know I'm leaving:

| Package | Remaining maintainers |
| --- | --- |
| `_2ship2harkinian` | @qubitnano |
| `_86box` | @jchv |
| `augustus`, `julius` | @Thra11 |
| `corsix-th` | @hughobrien |
| `gdevelop` | @tombert |
| `kew` | @Demine0, @ddogfoodd |
| `nzbhydra2` | @hesiod |
| `pcsx2` | @0david0mp, @GovanifY |
| `protonmail-desktop` | @rsniezek |
| `proxyman` | @nilathedragon |
| `spotify` (darwin) | @Enzime |
| `swiftlint` | @DimitarNestorov |
| `upscayl` | @Icy-Thought |
| `xcodes` | @0x120581f, @emilytrau |
| `xemu` | @marcin-serwin |
| `home-assistant-custom-components.volvo_cars` | @seberm |
| `nixosTests.seerr` | @fallenbagel |

AI disclosure: the commit and this description were prepared with Claude Code (claude-opus-5-5). I reviewed the diff and the text before submitting. The change only edits `meta.maintainers`. I verified it with `nixfmt --check` on all changed files, a grep showing no remaining `matteopacini` references, and evaluating `meta.maintainers` of affected packages.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585140
base-commit: 3dbfe6d644e30c15bb7129d7669bd08ae99591ef
