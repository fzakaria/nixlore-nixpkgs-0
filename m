From: "dennisse" <dennisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] file-rename: 0.20 -> 2.02
Date: Thu, 27 Aug 2026 12:32:18 +0000
Message-ID: <557035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557035
X-GitHub-Login: dennisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update File-Rename from 0.20 to 2.02.

Upstream release: https://metacpan.org/release/RMBARKER/File-Rename-2.02

On aarch64-darwin, the package builds and its test suite passes without the existing Darwin-specific workarounds, so those are removed in a separate commit.

Assisted-by: ChatGPT (GPT-5.6 Sol)

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
- [x] Fits https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md, [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/557035
base-commit: f7252b8a2bdc62907fe6fb4a968a6e86279c15dd
