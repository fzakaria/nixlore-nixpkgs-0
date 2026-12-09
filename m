From: "allonhadaya-maven" <allonhadaya-maven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pnpm: 12.9.0 -> 12.28.0
Date: Wed, 09 Dec 2026 15:11:30 +0000
Message-ID: <599874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599874
X-GitHub-Login: allonhadaya-maven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- Dropping 12-bump-webpki.patch: `webpki-root-certs` and `rustls-webpki` have been updated past those specified in the patch in [v12.15.0][1].  This should restore nixpkgs-update (i.e. r-ryantm) automatic updates for pnpm which currently [fail to apply the patch][2].
- Adding `zstd` as a build input which was also introduced as a dependency in [v12.15.0][3].

Updates:
- https://github.com/pnpm/pnpm/releases/tag/v12.9.0
- https://github.com/pnpm/pnpm/releases/tag/v12.9.1
- https://github.com/pnpm/pnpm/releases/tag/v12.10.0
- https://github.com/pnpm/pnpm/releases/tag/v12.10.1
- https://github.com/pnpm/pnpm/releases/tag/v12.11.0
- https://github.com/pnpm/pnpm/releases/tag/v12.11.1
- https://github.com/pnpm/pnpm/releases/tag/v12.11.2
- https://github.com/pnpm/pnpm/releases/tag/v12.12.0
- https://github.com/pnpm/pnpm/releases/tag/v12.12.1
- https://github.com/pnpm/pnpm/releases/tag/v12.13.0
- https://github.com/pnpm/pnpm/releases/tag/v12.14.0
- https://github.com/pnpm/pnpm/releases/tag/v12.15.0
- https://github.com/pnpm/pnpm/releases/tag/v12.16.0
- https://github.com/pnpm/pnpm/releases/tag/v12.16.1
- https://github.com/pnpm/pnpm/releases/tag/v12.17.0
- https://github.com/pnpm/pnpm/releases/tag/v12.18.0
- https://github.com/pnpm/pnpm/releases/tag/v12.19.0
- https://github.com/pnpm/pnpm/releases/tag/v12.20.0
- https://github.com/pnpm/pnpm/releases/tag/v12.21.0
- https://github.com/pnpm/pnpm/releases/tag/v12.22.0
- https://github.com/pnpm/pnpm/releases/tag/v12.23.0
- https://github.com/pnpm/pnpm/releases/tag/v12.24.0
- https://github.com/pnpm/pnpm/releases/tag/v12.25.0
- https://github.com/pnpm/pnpm/releases/tag/v12.25.1
- https://github.com/pnpm/pnpm/releases/tag/v12.26.0
- https://github.com/pnpm/pnpm/releases/tag/v12.27.0
- https://github.com/pnpm/pnpm/releases/tag/v12.28.0

[1]: https://github.com/pnpm/pnpm/commit/cd814501e6876869847c93f0d46310172340f8de
[2]: https://nixpkgs-update-logs.nixos.org/pnpm/2026-12-08.log
[3]: https://github.com/pnpm/pnpm/commit/b260a317ec41b6b55d9e4fce65e3b273348afa94

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] ~~Package update: when the change is major or breaking.~~
- [NixOS Release Notes]
  - [ ] ~~Module addition: when adding a new NixOS module.~~
  - [ ] ~~Module update: when the change is significant.~~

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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599874
base-commit: da7f48d1624e01cbcc190faf1b627a4962482764
