From: "sebsgent" <sebsgent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nbxplorer: 2.6.23 -> 2.6.25
Date: Thu, 10 Dec 2026 22:20:28 +0000
Message-ID: <600525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600525
X-GitHub-Login: sebsgent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210222028.HDWz44JnwDSH6LeDYGxdovVWizitP7zXmSHjYL7TokY@z>

Changes: https://github.com/btcpayserver/NBXplorer/compare/v2.6.23...v2.6.25

Upstream commits (subjects quoted verbatim; PR numbers omitted):

> * Update NuGet dependencies and adapt breaking APIs
> * Update NuGet dependencies
> * Update NBitcoin to 10.0.21
> * Update .NET 10 servicing images
> * Update Dapper to 2.1.100
> * Update Npgsql to 10.0.4
> * Update NBitcoin to 10.0.22
> * Update NBitcoin dependencies
> * Update NuGet dependencies
> * Update NuGet dependencies
> * Bump NBXplorer to 2.6.24 and NBXplorer.Client to 5.0.13
> * Update December .NET 10 servicing dependencies
> * bump

Assisted-by: Claude Code (Claude Opus 5.5)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/600525
base-commit: 8ae6d98ea030f3adcb4a4c916df580a4dba09a63
