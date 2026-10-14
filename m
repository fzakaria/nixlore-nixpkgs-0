From: "peat-psuwit" <peat-psuwit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [release-26.05] zoneminder: 1.36.38 -> 1.36.39+git20260703_cfac136 + fix CVE-2026-102296
Date: Wed, 14 Oct 2026 20:53:44 +0000
Message-ID: <574141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574141
X-GitHub-Login: peat-psuwit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zoneminder: 1.36.38 -> 1.36.39+git20260703_cfac136 + fix CVE-2026-102296

ZoneMinder has quietly released version 1.36.39 under 1.36.x series to
fix a number of security fixes. However, because NixOS unstable/26.11
has already moved to 1.38.x series and 1.36.x is now under "best-effort
security fixes" [^1], this will likely be the last update I get to do
for 1.36.x in NixOS 26.05 before it goes EoL in Dec 2026. So I've
decided to go ahead and bring in the tip of `release-1.36` branch, which
contains a few more security fixes, without waiting for another release.

For "changelog", see:

https://github.com/ZoneMinder/zoneminder/compare/1.36.38...41b48ee145b4012d173759210bd46e9deca7b821

[^1]: https://github.com/ZoneMinder/zoneminder/blob/master/SECURITY.md

Not-cherry-picked-because: unstable has advanced to 1.38.x series

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/574141
base-commit: 7529d323f8f9926b38df356da2483c2a4e759d00
