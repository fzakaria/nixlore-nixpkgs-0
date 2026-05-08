From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [release-25.11] weblate: mark as vulnerable
Date: Fri, 08 May 2026 12:12:00 +0000
Message-ID: <518039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518039
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of these issues are fixed on 5.17 (which we have on unstable).

Closes https://github.com/NixOS/nixpkgs/issues/510510
Closes https://github.com/NixOS/nixpkgs/issues/494757
Closes https://github.com/NixOS/nixpkgs/issues/510512
Closes https://github.com/NixOS/nixpkgs/issues/510520
Closes https://github.com/NixOS/nixpkgs/issues/510519
Closes https://github.com/NixOS/nixpkgs/issues/510516
Closes https://github.com/NixOS/nixpkgs/issues/510517
Closes https://github.com/NixOS/nixpkgs/issues/510511
Closes https://github.com/NixOS/nixpkgs/issues/510515
Closes https://github.com/NixOS/nixpkgs/issues/510513
Closes https://github.com/NixOS/nixpkgs/issues/510509
Closes https://github.com/NixOS/nixpkgs/issues/510518

The last three need to be fixed addressed on unstable as well.

## Things done

- Built on platform:
  - [ ] x86_64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/518039
base-commit: 4e1eb8c14e33d362825959a7845d6bcfaf1e73f8
