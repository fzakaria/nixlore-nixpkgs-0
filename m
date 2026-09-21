From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] matrix-hookshot: 7.4.0 -> 7.5.0
Date: Mon, 21 Sep 2026 09:28:18 +0000
Message-ID: <565474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565474
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.1
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.2
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.3
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.4.4
https://github.com/matrix-org/matrix-hookshot/releases/tag/7.5.0
7.4.3 and 7.4.4 contain security fixes:
- https://github.com/matrix-org/matrix-hookshot/security/advisories/GHSA-77cp-42c4-85vm
- https://github.com/matrix-org/matrix-hookshot/security/advisories/GHSA-5c49-6fvm-2xvc

7.4.1 necessitated a switch to pnpm, which was the main work in this update.

## Things done

Tested boot manually until the error that a config file could not be found (which is after requiring the native code).

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/565474
base-commit: 751e0e240dd7f0b2fa821413caab99a8fcc97fbb
