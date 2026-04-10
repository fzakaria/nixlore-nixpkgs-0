From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] doc: remove incorrect comment about latest Nextcloud version
Date: Fri, 10 Apr 2026 23:11:47 +0000
Message-ID: <508783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508783
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS 25.11 documentation reads:

> The current default by NixOS is nextcloud32 which is also the latest major version available.

However, this is not true. It is not the latest major version available from Nextcloud. It is also not the latest version available in Nixpkgs (even in the 25.11 channel).

So I think it is best to just remove this comment.

## Things done

The NixOS 25.11 (stable as of writing this) documentation reads:

> The current default by NixOS is nextcloud32 which is also the latest major version available.

However this is not true. It's not the latest version available from Nextcloud. And it is not even the latest version available in Nixpkgs (`nextcloud33` is available for 25.11 as well).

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
GitHub: https://github.com/NixOS/nixpkgs/pull/508783
base-commit: 0b26e9425a7008c052362b0749b9ebc62434cfdf
