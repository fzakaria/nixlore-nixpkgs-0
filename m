From: "tioan" <tioan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] garage-ui: init at 0.15.0
Date: Thu, 03 Dec 2026 23:16:08 +0000
Message-ID: <597255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597255
X-GitHub-Login: tioan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203231608.6rAre-6o8flUEyme1frmiodddMFqr1vvn9qMQQxxVTo@z>

## Description

New package `garage-ui` 0.15.0 ([Noooste/garage-ui](https://github.com/Noooste/garage-ui)): a web interface for [Garage](https://garagehq.deuxfleurs.fr/), the S3-compatible object store.

This PR takes over #580190 by @kleinbem. Many thanks for the groundwork!

### Why in addition to the official interface?

Garage has its own web interface. garage-ui, however, offers two things that are missing there:
- login via OIDC
- an object browser to view, upload and download the contents of buckets

### Compatibility with Garage v3

I tested garage-ui with `garage_3` (3.0.0-beta1). Bucket details, upload and download fail there. This is reported upstream as Noooste/garage-ui#165.

### My own use

I use garage-ui myself with Garage 2.6.0 and OIDC login via Pocket ID.

### Dependency

This PR contains the commit `maintainers: add tioan` from #595249. It should only be merged after #595249, or the commit is dropped on rebase once #595249 is merged.

### AI use

- @kleinbem created the original package with Claude Code (claude-opus-5-5).
- I made my changes, the NixOS test and the test runs with Claude Code (Claude Sonnet 5.5). I reviewed the changes and built them myself.
- I wrote this description in German and had it machine-translated.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR (aarch64-darwin). See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests] (`garage-ui` on x86_64-linux).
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597255
base-commit: 3788b83a83028a651669d594b04f72f4f1feb1a5
