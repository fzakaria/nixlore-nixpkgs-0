From: "jbiel" <jbiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pritunl-client: 1.4.4752.50 -> 1.4.4823.50
Date: Thu, 03 Dec 2026 00:58:36 +0000
Message-ID: <596869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596869
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Pritunl Client v1.4.4823.50](https://github.com/pritunl/pritunl-client/releases/tag/1.4.4823.50)

> * Fix failover connection failing from duplicate nonce

- Head `2bd3429d240d3968b6560c9dc065ad49a3d687ce`
- Preparation base `aaf625d859fc7922f53ffceae4af2f6aa893aa73`
- Automation `nixpkgs-update`, `nix-build`, Codex (GPT-6)
- Contributor review pending

- `x86_64-linux` · Nix 2.35.6 · sandbox enabled
- `nix-build -A pritunl-client --arg config '{ allowUnfree = true; }' --no-out-link` · PASS
- `pritunl-client version`, Bash completion syntax, `pritunl-client list` ↔ isolated Flatpak-mode service, Electron window under Xvfb · PASS
- [nixpkgs-review 4.0.0 Actions run](https://github.com/jbiel/nixpkgs-review-gha/actions/runs/47007678019) · PASS on `x86_64-linux`, `aarch64-linux`, `aarch64-darwin`
- [Full report](https://github.com/NixOS/nixpkgs/pull/596869#issuecomment-7363990741) · 1 affected package built per platform, 0 failures, 0 skipped

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596869
base-commit: aaf625d859fc7922f53ffceae4af2f6aa893aa73
