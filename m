From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lanzaboote-{tool,uefi-stub}: init at 1.2.0
Date: Tue, 03 Mar 2026 02:26:07 +0000
Message-ID: <496059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496059
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we have UEFI platform support via https://github.com/NixOS/nixpkgs/pull/477645, we can build the Lanzaboote CLI (previously [packaged](https://github.com/NixOS/nixpkgs/pull/263712) and [removed](https://github.com/NixOS/nixpkgs/pull/427792)) and UEFI stub ([PR'ed but never merged](https://github.com/NixOS/nixpkgs/pull/231951)).
I've only included x86_64 support because that's what I've built and tested.

I also applied the changes proposed by https://github.com/NixOS/nixpkgs/pull/368246

Since these were packaged/proposed, pinging previous maintainers: @blitz @nikstur @raitobezarius.
Let me know if you'd like to be added as maintainers.

Supersedes: https://github.com/NixOS/nixpkgs/pull/353052 (@baloo).

Thank you to everyone who has worked on this before me. I definitely couldn't have gotten UEFI to build without all your work!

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/496059
base-commit: a7d9cda44667742f4a535c9c1bc05fd7b18927f4
