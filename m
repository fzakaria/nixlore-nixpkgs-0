From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] [release-26.05] python3Packages.starlette-admin: 0.16.0 -> 1.0.1
Date: Wed, 16 Sep 2026 21:48:41 +0000
Message-ID: <564036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564036
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* manual backport of https://github.com/NixOS/nixpkgs/pull/562924 and a few before it
* fixes https://github.com/NixOS/nixpkgs/issues/562880

----

- **python3Packages.starlette-admin: 0.16.0 -> 0.16.1** from fd2e48a710648e9f4c5d4965533e2545dad573a3
- **python3Packages.starlette-admin: 0.16.1 -> 0.17.0** from 0f603bb65ba116d52f1d8a33c4c4b33ed6413462
- **python3Packages.starlette-admin: 0.17.0 -> 0.17.1** from 505669fcbff23fe25923c3a89bc34eb3523429e2
- **python3Packages.starlette-admin: 0.17.1 -> 1.0.1** from d9ec84a6d1dbee9e0ad247ed378a297dfcc43807

the final commit was modified to strip the changelog entry, this is kinda pushing it

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/564036
base-commit: e77910633dfd7b4caf12042bef3bb03a0024a8cf
