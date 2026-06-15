From: "justkrysteq" <justkrysteq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zennotes-desktop: init at 2.3.0
Date: Mon, 15 Jun 2026 00:48:16 +0000
Message-ID: <531832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531832
X-GitHub-Login: justkrysteq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds [ZenNotes](https://zennotes.org/) desktop client. ZenNotes is a keyboard-first local Markdown note-taking app with Vim motions, pretty similar to [Obsidian](https://obsidian.md/).

I am aware that [this PR](https://github.com/NixOS/nixpkgs/pull/530901) and [this PR](https://github.com/NixOS/nixpkgs/pull/531516) exist, yet they don't share the behavior I included for the [CLI](https://zennotes.org/#cli) and they don't take into account that the server version exists (for which I have another package already). 

I originally planned to get it upstreamed here after [this PR](https://github.com/ZenNotes/zennotes/pull/149) got merged, but it looks like the interest is higher than expected as proven by [this repo](https://github.com/ptdewey/zennotes-flake) and [this repo](https://github.com/Nuhddy/zennotes-flake), so to prevent more implementations of the same package from being created like [here](https://github.com/ZenNotes/zennotes/pull/176) I'm doing it now. I'll make a PR for the server package later because there's a smaller interest in it.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/531832
base-commit: 150c4ec2df0cc4072951d0e7f9a12ccb2bf50607
