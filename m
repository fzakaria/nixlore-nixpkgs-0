From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] v2raya: 2.2.7.5 -> 2.4.25
Date: Tue, 18 Aug 2026 08:54:34 +0000
Message-ID: <553840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553840
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates v2rayA from 2.2.7.5 to 2.4.25.

Starting with v2rayA 2.4, upstream exclusively uses a matching
`v2raya_core` binary instead of external V2Ray or Xray cores. This change:

- fetches the Xray submodule and builds `v2raya_core` from the same source and version as v2rayA;
- adds `v2raya_core` to the v2rayA runtime environment;
- removes the obsolete `v2ray` package dependency;
- removes `services.v2raya.cliPackage` with a migration error explaining the upstream change.

Changelog:
- https://github.com/v2rayA/v2rayA/releases/tag/v2.4.0
- https://github.com/v2rayA/v2rayA/releases/tag/v2.4.15
- https://github.com/v2rayA/v2rayA/compare/v2.2.7.5...v2.4.15

Tested the v2rayA service on x86_64-linux hardware.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [x] Follows the [automation/AI policy].

PR preparation assisted by OpenCode using OpenAI GPT-5.6-sol-fast.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/tree/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553840
base-commit: b2e32e92a528c0720d75fa3d915f8c872343357c
