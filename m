From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] [Backport to release-25.11] gemini-cli: 0.17.1 -> 0.25.2
Date: Fri, 30 Jan 2026 17:09:07 +0000
Message-ID: <485405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485405
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes:
https://github.com/NixOS/nixpkgs/issues/485368

Backports of:
https://github.com/NixOS/nixpkgs/pull/466152
https://github.com/NixOS/nixpkgs/pull/468089
https://github.com/NixOS/nixpkgs/pull/470095
https://github.com/NixOS/nixpkgs/pull/471774
https://github.com/NixOS/nixpkgs/pull/472079
https://github.com/NixOS/nixpkgs/pull/474041
https://github.com/NixOS/nixpkgs/pull/474579
https://github.com/NixOS/nixpkgs/pull/475393
https://github.com/NixOS/nixpkgs/pull/475559
https://github.com/NixOS/nixpkgs/pull/477740
https://github.com/NixOS/nixpkgs/pull/478302
https://github.com/NixOS/nixpkgs/pull/477740
https://github.com/NixOS/nixpkgs/pull/484014
https://github.com/NixOS/nixpkgs/pull/484014

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485405
base-commit: 143b2bfbab688f6eccea71a798467b90eb53d970
