From: "rhousand" <rhousand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yet-another-cloudwatch-exporter: init at 0.67.0
Date: Wed, 29 Jul 2026 18:58:10 +0000
Message-ID: <547172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547172
X-GitHub-Login: rhousand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Adds `yet-another-cloudwatch-exporter` (YACE), a Prometheus exporter for AWS
  CloudWatch metrics. It discovers AWS resources and exports their CloudWatch
  metrics (e.g. EC2 `CPUCreditBalance`, EBS `BurstBalance`) for scraping by
  Prometheus covering AWS-billed limits that `node_exporter` can't see.

  Homepage: https://github.com/nerdswords/yet-another-cloudwatch-exporter
  Changelog: https://github.com/nerdswords/yet-another-cloudwatch-exporter/releases/tag/v0.67.0

  New package at v0.67.0, `pkgs/by-name`, built with `buildGoModule`.
  `meta.mainProgram = "yace"`, `versionCheckHook` smoke test, `nix-update-script`
  for updates. Requires Go ≥ 1.25 (satisfied by the current default toolchain).

  I intend to maintain this package.

  Derivation drafted with AI assistance (see the `Assisted-by:` commit trailer);
  reviewed, built, and tested by me.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/547172
base-commit: 5c406c24ab27a146b8321f419a5536e3cf6842a0
