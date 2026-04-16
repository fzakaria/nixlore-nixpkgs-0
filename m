From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wakatime-cli: 2.2.0 -> 2.3.0
Date: Thu, 16 Apr 2026 17:19:59 +0000
Message-ID: <510658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510658
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wakatime/wakatime-cli/compare/v2.2.0...v2.3.0
Changelogs:
> https://github.com/wakatime/wakatime-cli/releases/tag/v2.2.3
> https://github.com/wakatime/wakatime-cli/releases/tag/v2.2.4
> https://github.com/wakatime/wakatime-cli/releases/tag/v2.2.5
> https://github.com/wakatime/wakatime-cli/releases/tag/v2.2.7
> https://github.com/wakatime/wakatime-cli/releases/tag/v2.2.8
> https://github.com/wakatime/wakatime-cli/releases/tag/v2.3.0

Also re-enable some disabled tests and set `__darwinAllowLocalNetworking = true`.

I can’t figure out why `TestLoadParams_APIKey_FromVault_Err_Darwin` is failing, though. I’m pretty sure it failed before but was just never run.


## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/510658
base-commit: d27b151c585b0fbfe00a36608f5203e0851d73b0
