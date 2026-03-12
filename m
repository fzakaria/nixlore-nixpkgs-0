From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.11] envoy: 1.36.2 -> 1.36.5
Date: Thu, 12 Mar 2026 23:43:59 +0000
Message-ID: <499409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499409
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport of #498994.

* https://www.envoyproxy.io/docs/envoy/latest/version_history/v1.36/v1.36.3
* https://www.envoyproxy.io/docs/envoy/latest/version_history/v1.36/v1.36.4
* https://www.envoyproxy.io/docs/envoy/latest/version_history/v1.36/v1.36.5

Fixes https://github.com/NixOS/nixpkgs/issues/498813 (https://github.com/advisories/GHSA-c23c-rp3m-vpg3)
Fixes https://github.com/NixOS/nixpkgs/issues/498814 (https://github.com/advisories/GHSA-ghc4-35x6-crw5)
Fixes https://github.com/NixOS/nixpkgs/issues/498817 (https://github.com/advisories/GHSA-3cw6-2j68-868p)
Fixes https://github.com/NixOS/nixpkgs/issues/498819 (https://github.com/advisories/GHSA-56cj-wgg3-x943)
Fixes https://github.com/NixOS/nixpkgs/issues/498816 (https://github.com/advisories/GHSA-84xm-r438-86px)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/499409
base-commit: c52f5b6520c778c38ee46c4f9b571abbe0dfb5cb
