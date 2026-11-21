From: "deviantintegral" <deviantintegral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sqlite: add patches for CVE-2026-119586
Date: Sat, 21 Nov 2026 02:10:51 +0000
Message-ID: <591125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591125
X-GitHub-Login: deviantintegral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backports fixes from sqlite for CVE-2026-119586 which have been committed but not released yet.

- https://sqlite.org/src/info/d684ccc9ec4e41d8
- https://sqlite.org/src/info/f2be7c2a98f2dc65
- https://sqlite.org/src/info/d486e997908bbd1b
- https://sqlite.org/src/info/8981033053d69c0a

The files are included in the PR as there doesn't seem to be an automation friendly method / CDN for downloading patches at build time.

For reference, openSUSE has started this as well: https://build.opensuse.org/request/show/1398213

I will mark this as draft until I've completed the checklist below and to give CI a chance to give me any feedback.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].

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

Assisted-by: Claude Code (claude-opus-5-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591125
base-commit: 53b9fb5dc784f084b89ea8ac6c4221fdba010099
