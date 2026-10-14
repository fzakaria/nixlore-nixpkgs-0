From: "rickprice" <rickprice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] non-mixer-xt, non-timeline-xt: init at 2.0.15, 2.0.9
Date: Wed, 14 Oct 2026 01:19:49 +0000
Message-ID: <573844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573844
X-GitHub-Login: rickprice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two new packages from the "Non" suite reboot maintained by Stazed:

- [non-mixer-xt](https://github.com/Stazed/non-mixer-xt) 2.0.15 — modular JACK audio mixer with extended LV2, CLAP, and VST(2) support; a continuation of the original Non-Mixer.
- [non-timeline-xt](https://github.com/Stazed/non-timeline-xt) 2.0.9 — modular multitrack audio recorder/timeline for JACK; a continuation of Non-Timeline/Non-DAW.

Both pull in the same `nonlib-xt`/`non-FL` dependencies from the same upstream author, which is why they're bundled into one PR — each package is still its own commit.

I use both of these daily in my own JACK setup, which is what prompted packaging them.

This PR was prepared with assistance from Claude Code (claude-sonnet-5); all generated code was reviewed, and both packages were built and smoke-tested locally before submission. See the `Assisted-by` trailers on the individual commits for commit-level disclosure.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573844
base-commit: e73cff84c5f94d59c2a80f9e7b9f687c9809c6a6
