From: "seberm" <seberm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lndinit: add update script with developer signature verification
Date: Fri, 09 Oct 2026 10:37:32 +0000
Message-ID: <572086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572086
X-GitHub-Login: seberm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

This PR is a follow-up for:
- https://github.com/NixOS/nixpkgs/pull/571891#issuecomment-6077742761

The update script tries to check the lndinit project's tag signatures.

I tried to check the signatures on the project release tags, and the last correctly signed tag (by a developer, not GitHub Web UI) appears to be [`v0.1.29-beta`](https://github.com/lightninglabs/lndinit/releases/tag/v0.1.29-beta) - signed by @guggero (GPG key ID: `8E4256593F177720`).

@guggero, @bhandras can you please confirm? Is this intentional or could that be fixed for future lndinit releases?

Setting the PR as a draft until it gets resolved.

Thanks!

CC: @prusnak

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/572086
base-commit: 8bab8f0c22808efd63a252018cb0d7c002a13511
