From: "shahzadp" <shahzadp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] README: drop the contributors badge
Date: Wed, 18 Nov 2026 19:38:45 +0000
Message-ID: <590043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590043
X-GitHub-Login: shahzadp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #589589.

The contributors badge (`img.shields.io/github/contributors-anon/NixOS/nixpkgs`)
returns HTTP 408 (Request Timeout): the endpoint has to paginate the full
contributor list for a repo this size, and both `contributors-anon` and
`contributors` time out the same way (verified 2026-11-19), as does
`contrib.rocks/image?repo=NixOS/nixpkgs` (HTTP 200, empty body). Rather than
swap it for another badge, this PR drops it; the README keeps just the
supporters badge.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`. (README-only change)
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

Assisted-by: OpenCode (Inkling 2 Small Free) — summary drafted with assistance, reviewed by @shahzadp.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590043
base-commit: 4a6b38065e020d7aac6eb41df48706dbf638f0dc
