From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Sun, 09 Aug 2026 12:49:33 +0000
Message-ID: <550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds [Prime Agent](https://github.com/PrimeIntellect-ai/prime-agent), a self-improving RLM coding and research agent, at version 0.9.8. The package is built from the upstream source with `buildNpmPackage` and provides the `prime-agent` command.

The upstream npm lockfile omits registry metadata for workspace dependencies, so the package applies `npm-lockfile-fix` while fetching the source. The workspace packages are built explicitly because the root package is not the CLI. On Linux, unused prebuilt ZeroMQ variants are removed and native modules are patched for Nixpkgs libraries.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Automation disclosure

This PR was prepared with assistance from `prime-agent` using the OpenAI Luna 5.6 model. The resulting Nix expression, build behavior, metadata, tests, and submission details were manually reviewed and validated before submission.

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

Original PR  here: https://github.com/NixOS/nixpkgs/pull/550244

> Closing this PR as it can no longer be reopened. GitHub marks a PR permanently closed when its head branch is force-pushed (the reopen button is disabled with "branch was forced-pushed or recreated").

> What happened: the commit was re-squashed inside a shallow clone, which produced a commit disconnected from nixpkgs history (no common ancestor with master). Force-pushing it triggered the auto-close. The branch now contains a single clean commit (#a24bc047) based on current master.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/550774
base-commit: ee671cfa9178f20fe203779384b48b73607970cc
