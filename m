From: "fraggerfox" <fraggerfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yopass: 14.9.0 -> 16.0.1
Date: Sun, 01 Nov 2026 15:00:29 +0000
Message-ID: <581794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581794
X-GitHub-Login: fraggerfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/jhaals/yopass/releases/tag/16.0.1
- https://github.com/jhaals/yopass/releases/tag/16.0.0
- https://github.com/jhaals/yopass/releases/tag/15.1.0
- https://github.com/jhaals/yopass/releases/tag/15.0.0
- https://github.com/jhaals/yopass/releases/tag/14.10.1

Breaking changes
- `OIDC_ALLOWED_DOMAIN` now aborts startup and must become `OIDC_ALLOWED_DOMAINS`.
- Boolean settings must be literally `true`/`false`
- A disk file store directory must exist and be private to the service account.

Upstream now requires Go 1.27.3, hence `buildGoLatestModule`, and added a `go.work` for the AWS CDK deployment that makes `go mod vendor` refuse to run, hence `GOWORK=off`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581794
base-commit: 0134fe0dcb73c4dd7192d157313c8416b0960412
