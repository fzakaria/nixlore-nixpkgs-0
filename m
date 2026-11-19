From: "rawquartz" <rawquartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] svt-av1: 4.1.0 -> 4.3.1
Date: Thu, 19 Nov 2026 21:38:15 +0000
Message-ID: <590616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590616
X-GitHub-Login: rawquartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/pull/542543
Supersedes (closed already) https://github.com/NixOS/nixpkgs/pull/586401

Changelogs:
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.2.0
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.3.0
- https://github.com/AOMediaCodec/SVT-AV1/releases/tag/v4.3.1

Upstream's canonical repo was changed from GitLab (now read-only) to GitHub back in v4.3.0 (https://github.com/AOMediaCodec/SVT-AV1/commit/e3d63405f9ba8219913a7276c2c47d10e5d022fe).

New `ignoredVersions = "-";` in `gitUpdater` makes it so `sort --version-sort` skips `-rc` and `-cqp-extended` tags (not final releases). so they can be auto skipped in the future.

`svt-av1` and `ffmpeg` (`withSvtav1 = true`) tested on `x86_64-linux` against `nixos-unstable`.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/590616
base-commit: e77193f2871b42c009cdaeecb3a85d94a91894c6
