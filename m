From: "ptarjan" <ptarjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] watchman: 2025.10.13.00 -> 2026.01.19.00
Date: Tue, 20 Jan 2026 02:26:17 +0000
Message-ID: <481833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481833
X-GitHub-Login: ptarjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Facebook infrastructure stack to 2026.01.19.00:
- folly: 2025.10.13.00 -> 2026.01.19.00
- fizz: 2025.10.13.00 -> 2026.01.19.00
- mvfst: 2025.10.13.00 -> 2026.01.19.00
- wangle: 2025.10.13.00 -> 2026.01.19.00
- fbthrift: 2025.10.13.00 -> 2026.01.19.00
- fb303: 2025.10.13.00 -> 2026.01.19.00
- edencommon: 2025.10.13.00 -> 2026.01.19.00
- watchman: 2025.10.13.00 -> 2026.01.19.00

Additional fixes for compatibility with the new version:
- **folly**: Removed obsolete `fix-__type_pack_element.patch`, as upstream fixed the issue differently using `folly::traits_detail::type_pack_element_fallback`
- **mvfst**: Fixed `postPatch` to conditionally handle the removed `quic/dsr` directory

Updates were performed using `pkgs/by-name/wa/watchman/update.sh`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481833
base-commit: 5ec3546a11077fb67f9649eac28dbd2ef8e99f2e
