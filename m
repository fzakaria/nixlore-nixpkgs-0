From: "marcg03" <marcg03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] ankiAddons.crowdanki: init at 0.9.6
Date: Sat, 26 Sep 2026 09:38:51 +0000
Message-ID: <567116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567116
X-GitHub-Login: marcg03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Added ankiAddons.crowdanki [Anki Addon](https://ankiweb.net/shared/info/1788670778)
- Added myself as maintainer

Tested with:
```
nix-shell -I nixpkgs=. -p 'anki.withAddons [ ankiAddons.crowdanki ]' --run 'XDG_DATA_HOME=/tmp/xdg-snap anki -b /tmp/anki-snap'
```
**AI Assistance**: I used Claude Opus 5.5 for research and debugging:
- find existing code patterns in nixpkgs
- read upstream CrowdAnki to figure out what/how to patch

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `99147ca8a9fee893da618ee518986de334c04a05`

---
### `x86_64-linux`

  ✅ 1 package built:

- ankiAddons.crowdanki

---
GitHub: https://github.com/NixOS/nixpkgs/pull/567116
base-commit: 016eee91b93ff995a7e5e0469b06c6c79aeea71b
