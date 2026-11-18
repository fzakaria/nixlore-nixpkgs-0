From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] corretto: update 11, 17, 21 and 25 for CVE-2026-114938
Date: Wed, 18 Nov 2026 09:55:06 +0000
Message-ID: <589861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589861
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Corretto 11, 17, 21, and 25 to the [November 2026 security releases](https://aws.amazon.com/about-aws/whats-new/2026/11/amazon-corretto-nov-2026-updates/).

| Package | Previous | Updated |
| --- | --- | --- |
| `corretto11` | `11.0.30.7.1` | `11.0.33.1.1` |
| `corretto17` | `17.0.17.10` | `17.0.21.1.2` |
| `corretto21` | `21.0.9.11.1` | `21.0.13.1.2` |
| `corretto25` | `25.0.1.9.1` | `25.0.5.1.2` |

The 17, 21, and 25 updates address [CVE-2026-114938 (Java4Shell)](https://explore.alas.aws.amazon.com/CVE-2026-114938.html). Corretto 11 is included to align with AWS’s November release. See also the [Corretto 17 changelog](https://github.com/corretto/corretto-17/blob/17.0.21.1.2/CHANGELOG.md).

Bring in the refreshed Gradle patches and packaging fixes from @rollf’s #589952. The tarball build uses `bsdtar` and skips `commitId.txt` and `README.JAVASE`, which are absent from the source checkout.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/589861
base-commit: ae2985c1ad0927b77cd07e9c9eb45b17453c0119
