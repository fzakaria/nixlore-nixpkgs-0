From: "frantathefranta" <frantathefranta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stayrtr: 0.6.2 -> 0.6.4
Date: Thu, 19 Mar 2026 13:40:27 +0000
Message-ID: <501309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501309
X-GitHub-Login: frantathefranta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.6.4:
*    Move server metrics to its own package by @randomthingsandstuff in https://github.com/bgp/stayrtr/pull/159
*   Port PR#133 to new metrics structure by @randomthingsandstuff in https://github.com/bgp/stayrtr/pull/160
*    go fmt ci/cd check because this is annoying by @randomthingsandstuff in https://github.com/bgp/stayrtr/pull/161

0.6.3:
* feat: add http endpoint to view connected clients by @floatingstatic in https://github.com/bgp/stayrtr/pull/143
* Fix race sending error report before tcp connection closed by @floatingstatic in https://github.com/bgp/stayrtr/pull/142
* Update required go version in doc by @arjenz in https://github.com/bgp/stayrtr/pull/144
* Fix RPM packaging process by @kw4tts in https://github.com/bgp/stayrtr/pull/148
* Issue https://github.com/bgp/stayrtr/issues/145 fix: Avoid sending stale data, properly handle errRPKIJsonFileTooOld by @lukastribus in https://github.com/bgp/stayrtr/pull/146
* Added Environment variable for the --cache flag (STAYRTR_CACHE) by @tim427 in https://github.com/bgp/stayrtr/pull/130

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [X] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/501309
base-commit: 8622fff25161ba6d785d2a32c35bd3aeb254a598
