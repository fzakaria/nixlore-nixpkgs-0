From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libmad: 0.15.1b -> 0.16.5, switch to new upstream
Date: Sun, 06 Sep 2026 04:21:37 +0000
Message-ID: <560413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560413
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://codeberg.org/tenacityteam/libmad/src/tag/0.16.5/CHANGES
release: https://codeberg.org/tenacityteam/libmad/releases/tag/0.16.5

several distros seem to have migrated to this new upstream, and it seems to have/obsolete all of the patches we were carrying earlier.

- debian: https://salsa.debian.org/multimedia-team/libmad/-/blob/8a9b2c6c22b9a14239e8d09621a44ace7a2c0005/debian/control#L11
- fedora: https://src.fedoraproject.org/rpms/libmad/blob/40182ca2fb1b5cf1a4a76e1e1e7aa588f3fe5c8c/f/libmad.spec#_8
- homebrew: https://github.com/Homebrew/homebrew-core/blob/b0996f840c3a6c53c8926ac31f43676061a84b7c/Formula/m/mad.rb#L3
- other ones too; see anything with 0.16.4/0.16.5 at https://repology.org/project/libmad/versions

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`. (built on x86_64-linux except for `audacity`, since that is already failing: https://hydra.nixos.org/build/349415931)
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/560413
base-commit: 5f65b1bcf243b1cd0678a441d2ae5fcb92d17ede
