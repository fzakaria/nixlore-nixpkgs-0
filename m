From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.py-sr25519-bindings: 0.2.2 -> 0.2.3, update metadata
Date: Fri, 06 Mar 2026 22:02:42 +0000
Message-ID: <497374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497374
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to 0.2.3 to fix build and compatibility with Python 3.14
  - Changelog: https://github.com/JAMdotTech/py-sr25519/releases/tag/v0.2.3
  - Diff: https://github.com/JAMdotTech/py-sr25519/compare/v0.2.2...v0.2.3
  - Hydra: https://hydra.nixos.org/build/322207621/nixlog/3
  - Tracking: #475732
  - Closes https://github.com/NixOS/nixpkgs/pull/465257
- Fix repo URL in `meta.homepage`, update `src` owner and repo accordingly
  - [Original repo](https://github.com/polkascan/py-sr25519-bindings) redirects to [new repo](https://github.com/JAMdotTech/py-sr25519)
- Add `meta.changelog`

## Things done

- Built on platform:
  - [x] x86_64-linux — `python3{12,13,14}Packages.py-sr25519-bindings`
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/497374
base-commit: 67063f61d1b843adc3d0f2fa415977b03d258ad0
