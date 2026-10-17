From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ssl-proxy: drop
Date: Sat, 17 Oct 2026 13:19:50 +0000
Message-ID: <575257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575257
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs version was unmaintained since February 2024. Upstream is unmaintained since March 2025.

In nixpkgs we pin a commit with a go lock pulling go crypto from 2022 [1]. Current upstream master branch is only slightly less horrible, pinning 0.36.0 [2] from 2025-03-05 [3].

Noone should be running questionably outdated reverse proxy software. Considering upstream is dead [4],[5], removal from nixpkgs is sensible.

[1] https://github.com/suyashkumar/ssl-proxy/blob/6b0f364be9bbf0de46520a6b85d30792fcc3cb80/go.mod#L7
[2] https://github.com/suyashkumar/ssl-proxy/blob/7cf7ab6b7bb433c013e0eefc00e95536a9248047/go.mod#L7
[3] https://go.googlesource.com/crypto/+/refs/tags/v0.36.0
[4] https://github.com/suyashkumar/ssl-proxy/pulls
[5] https://github.com/suyashkumar/ssl-proxy/commits/master/

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/575257
base-commit: 27550a4ca428d877a07bb754e14f91951b7c23e3
