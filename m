From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] magika-cli: 1.0.1 -> 1.0.2
Date: Fri, 27 Feb 2026 12:52:46 +0000
Message-ID: <494811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494811
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/magika/compare/cli/v1.0.1...cli/v1.0.2

- Remove `versionCheckProgramArg` to align style with 116036d574992ee61d97d16c4b065dca3f871974

- Set envs for [ort-sys@2.0.0-rc.11](https://github.com/pykeio/ort/releases/tag/v2.0.0-rc.11) update

- This version drops `x86_64-darwin` support. I think no updates to the `meta` section are needed: https://github.com/google/magika/commit/6236689eee514912453b34b8a61a03dc6f25315c
```console
>nix-build --attr pkgs.magika-cli.passthru.tests
...
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 1.0.2 in the output of the command /nix/store/y2fyxij1jnwma7hchw4lmid7rikksxzr-magika-cli-1.0.2/bin/magika --version
magika 1.0.2 standard_v3_3
Finished versionCheckPhase
no Makefile or custom installCheckPhase, doing nothing
building '/nix/store/i6byab5hyc7xhif5i1wwbj1rrv6h5g6c-actual.drv'...
building '/nix/store/8zy64gbiq1xny6800ccz4qp6509yd9cf-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong.drv'...
Checking:
magika detects the correct language from content even when the file extension is wrong
expected /nix/store/4rpa0g7l3pfj85bhfhx8k9cqb1bqxqz8-expected and actual /nix/store/44vmgkyk7ih6jrr1w3959jy2vwvdsfls-actual match.
OK
/nix/store/dqz3cdd9vsgxp76gbnxsjg7w6b5wrgxv-equal-contents-magika-detects-the-correct-language-from-content-even-when-the-file-extension-is-wrong
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/494811
base-commit: 4a9c28f19e6eef3e2dd17bc2732616b5d1ea6bbb
