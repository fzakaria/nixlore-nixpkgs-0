From: "immanuwell" <immanuwell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] droast: init at 1.8.0
Date: Fri, 24 Jul 2026 18:50:54 +0000
Message-ID: <545343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545343
X-GitHub-Login: immanuwell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds droast, an opinionated Dockerfile linter, built reproducibly from the upstream 1.8.0 source tag

Validation:
- `nix build .#droast --no-link`
- `droast --version`
- `droast --help`

The packaged source is a github archive rather than a git checkout
The upstream CLI test cases that require a `.git` directory are therefore disabled in the Nix build; the installed executable is validated with `versionCheckHook`

Future release updates are supported by `nix-update-script`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545343
base-commit: 72a81828d2b0f47641da4cc42a53e89e05245940
