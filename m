From: "aykhans" <aykhans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] sarin: init at 1.4.0
Date: Sun, 26 Jul 2026 22:42:06 +0000
Message-ID: <546108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546108
X-GitHub-Login: aykhans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: **sarin**, a high-performance HTTP load testing tool built with Go
and [fasthttp](https://github.com/valyala/fasthttp). It supports count/duration
based tests, templated dynamic requests (340+ functions), Lua/JS request
scripting, multiple proxy protocols (HTTP/HTTPS/SOCKS5/SOCKS5H), and
configuration via CLI, YAML and environment variables.

Homepage: https://github.com/aykhans/sarin

The project has published releases and a Docker image on Docker Hub (see the
release-downloads and Docker-pulls badges in the README).

Notes:
- `passthru.updateScript = nix-update-script { }` for automated version bumps.
- `versionCheckHook` verifies the installed binary reports its version.
- Also cross-compiles cleanly for aarch64-linux (`pkgsCross.aarch64-multiplatform.sarin`).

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
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/546108
base-commit: a331d4d6748493c672ed919f9e7e6eb87d6b3518
