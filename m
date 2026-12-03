From: "Max-42" <Max-42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] vscode: 1.148.0 -> 1.149.0
Date: Thu, 03 Dec 2026 15:04:28 +0000
Message-ID: <597080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597080
X-GitHub-Login: Max-42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport https://github.com/NixOS/nixpkgs/pull/596581 to release-26.11:

 Had to resolve a merge conflict because [the automatic backport of @nixpkgs-ci (bot) to release-26.11 failed.](https://github.com/NixOS/nixpkgs/pull/596581#issuecomment-7371576411).
That was because I think https://github.com/NixOS/nixpkgs/commit/e4d4c28121ee40a942c26352bce0b80751c740b1 changed `longName` and `rev` was too near for git.

 See here: https://github.com/NixOS/nixpkgs/commit/e4d4c28121ee40a942c26352bce0b80751c740b1#diff-f9d6b16d5e4f485ab53a0d7c4c3320e3821f820040a14fc3ca092ae16b9d5e7dL54

> Update Visual Studio Code from 1.148.0 to 1.149.0.

> Updates hashes and version for vscode.

> Changelog: https://code.visualstudio.com/updates/v1_149 (cherry picked from commit 28138a79fdc867c5e617aaed1454f038e649aecb)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] binary file, in `./results/vscode-x86_64-linux/bin/code`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/597080
base-commit: be522f3701481b6534947df32139c4b64e623ac4
