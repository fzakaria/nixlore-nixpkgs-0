From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Scenedetect 0.7
Date: Fri, 17 Jul 2026 09:12:24 +0000
Message-ID: <542867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542867
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Updates `scenedetect` from 0.6.7.1 to 0.7.

Since 0.7 is a breaking API change and the current `dvr-scan` release (1.8.2) only supports the 0.6 series, `dvr-scan` is pinned to a new `scenedetect_0_6` package until a compatible `dvr-scan` release is available. Upstream's scenedetect 0.7 support currently lives only in the unreleased `dvr-scan` 2.0 branch, so `scenedetect_0_6` and `pkgs/development/python-modules/scenedetect/0.6.nix` should be removed once that lands.

Closes #542823

### AI disclosure

Prepared with assistance from Claude Code (Claude Opus 4.8). I reviewed all changes; correctness was verified by building `python3Packages.scenedetect`, `python3Packages.scenedetect_0_6`, and `dvr-scan` and running their test suites — including a `nix-build --check` rebuild of `dvr-scan` to confirm its tests pass against the pinned scenedetect 0.6. The commits carry `Assisted-by:` trailers per the automation/AI policy.

## Things done



- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and &#34;core&#34; functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542867
base-commit: f4f2ebecfba7a858b8fecdf00d923c19f9ad871c
