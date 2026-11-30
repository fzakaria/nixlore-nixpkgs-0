From: "djcopley" <djcopley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fastlane: 2.240.1 -> 2.242.0
Date: Mon, 30 Nov 2026 00:13:04 +0000
Message-ID: <595309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595309
X-GitHub-Login: djcopley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/fastlane/fastlane/releases/tag/2.241.0
- https://github.com/fastlane/fastlane/releases/tag/2.241.1
- https://github.com/fastlane/fastlane/releases/tag/2.241.2
- https://github.com/fastlane/fastlane/releases/tag/2.242.0

Notable upstream changes:

> * [deliver] add iphone duo screenshot sizes (#30444) via Tim Shedor (`@tshedor`)
> * [frameit] add iPhone Duo frame support (#30458) via Vlad (`@brightsider`)
> * [action][hockey] remove hockey action (#30604) via Jerome Lacoste (`@lacostej`)
> * [action][typetalk] remove typetalk action (#30603) via Jerome Lacoste (`@lacostej`)

cc @nicknovitski @shahrukh330

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595309
base-commit: 100765ad5e9e459b223ccb6c9461ebe2d5e9106c
