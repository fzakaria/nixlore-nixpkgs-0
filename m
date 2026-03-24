From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] obs-studio-plugins: update 6 plugins to latest
Date: Tue, 24 Mar 2026 22:20:54 +0000
Message-ID: <503182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503182
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to contribute a batch of OBS Studio plugin updates. All 6 have been built, installed on NixOS, and verified working in OBS Studio 32.1.0. I manually launched OBS, confirmed all plugins loaded in the Plugin Manager, and tested that filters (e.g. Glow from obs-stroke-glow-shadow, Move Transition override) are functioning correctly.

- obs-move-transition: 3.1.5 -> 3.2.1
- obs-source-clone: 0.2.1 -> 0.2.3
- obs-stroke-glow-shadow: v1.5.2 -> v1.5.3
- obs-multi-rtmp: 0.6.0.1 -> 0.7.3.2 (removed merged Qt fix patch, updated install layout)
- advanced-scene-switcher: 1.32.6 -> 1.32.9
- obs-livesplit-one: 0.4.1 -> 0.4.2

Note: obs-advanced-masks, obs-color-monitor, obs-scene-as-transition, and obs-transition-table also have upstream updates available but their new versions link `Qt::GuiPrivate` which is not currently resolved by the nixpkgs Qt6 packaging. Those are left for a follow-up.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/503182
base-commit: b99cdaf95aacf009a2bafd1e9a230e04316516d9
