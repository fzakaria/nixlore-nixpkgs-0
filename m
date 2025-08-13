From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] duckstation-unofficial: init at 0.1-9483
Date: Wed, 13 Aug 2025 00:10:38 +0000
Message-ID: <433242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433242
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Context:
- https://github.com/NixOS/nixpkgs/issues/341915
- https://github.com/NixOS/nixpkgs/issues/342570
- https://github.com/NixOS/nixpkgs/pull/430501

This PR adds the `duckstation-unofficial` package attributes which ships the latest version of duckstation under the CC-BY-NC-ND 4.0 which is considered unfree by nixpkgs and thus will not be built by hydra.

My stance on copyright and nixpkgs has changed since I first started contributing as I've started reading more of the community's opinions and my own have developed. My current opinion is that we aren't in violation of any copyright statute by distributing a derivation build script to package duckstation. Upstream simply has no right to forbid the distribution of this derivation nor the right to prevent users from using it. Even if upstream decided to make duckstation closed source and all public links closed, we would still be in our right to distribute a wrapper over the publicly available appimage release.

When launching this package, one is greeted with a warning about using an unofficial build and directs users to the official releases by upstream, this warning can be disabled for subsequent launches.

Whether or not this PR is suitable to be merged, I'm still content with publishing a usable derivation builder for duckstation that people can use out-of-tree if they so wish to.

I've tested running my copy of Crash Bandicoot 1 using a CRT shader on Vulkan.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/433242
base-commit: eb998df504dfea1b8e4d7e50d9b1320fcf3707b9
