From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] frankenphp: 1.12.7 -> 1.13.2
Date: Thu, 22 Oct 2026 12:30:57 +0000
Message-ID: <577351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577351
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/php/frankenphp/releases/tag/v1.13.2

- Fixes CVE-2026-111943: Go 1.27.3 apparently necessary to untrust eMudhra certs. https://github.com/php/frankenphp/issues/2732#issuecomment-6319762039 — but does it also need something like https://github.com/NixOS/nixpkgs/pull/576534/changes? (I'm not a Go dev, so if I'm misunderstanding something here, please feel free to close.)
- Fixes GHSA-6q3j-62j9-f9hh
- Fixes GHSA-fq24-r53r-xcx3
- Fixes GHSA-ccgp-ch9h-533f
- Fixes GHSA-4gfw-9v29-gp9h

(CVE-2026-109618 / CVE-2026-109619 PHP2Shell fixed by PHP package update.)

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [X] Basic functionality of all binary files, usually in `./result/bin/`.
  - [X] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/577351
base-commit: 659b1cbf16794cb6891b35ad6129f65377d222d9
