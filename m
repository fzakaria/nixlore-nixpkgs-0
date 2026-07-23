From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] purefetch: init at 0.2.7
Date: Thu, 23 Jul 2026 21:19:40 +0000
Message-ID: <545037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545037
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [purefetch](https://github.com/ooonea/purefetch), a customizable terminal system information tool for Linux and macOS, at [0.2.7](https://github.com/ooonea/purefetch/blob/v0.2.7/CHANGELOG.md). It is written in Rust without crate dependencies; some probes use installed system commands. The first commit adds its upstream author to the maintainer list.

This update includes the Asahi Linux artwork and recognizes the `fedora-asahi-remix` OS ID used by current Fedora Asahi Remix installations. Program code is MIT OR Apache-2.0; bundled artwork has separate terms in upstream [CREDITS.md](https://github.com/ooonea/purefetch/blob/v0.2.7/CREDITS.md), including CC BY-SA 4.0 for Asahi, reflected in the package metadata.

Built on x86_64-linux: 27 Rust tests, the version check and seven upstream CLI tests passed (the macOS-only test is skipped). No Darwin or aarch64 Nixpkgs build was run for this update. The [upstream release CI](https://github.com/ooonea/purefetch/actions/runs/40846269773) passed all eight jobs, including both macOS architectures and the three emulated Linux targets.

Original packaging assisted by Claude Code (Claude Fable 5); update, validation and this description assisted by OpenAI Codex (GPT-6).

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545037
base-commit: e82e2f9c0649ca051efda5c304403897cc0d26d0
