From: "dillonfrederica" <dillonfrederica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tabby: 0.28.0 -> 0.32.0
Date: Fri, 30 Jan 2026 14:58:34 +0000
Message-ID: <485360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485360
X-GitHub-Login: dillonfrederica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Description
Update tabby from 0.28.0 to 0.32.0.

This update addresses several build issues and brings the package up to date with the latest features.

Changes
Update version and hashes: Bump to 0.32.0.

Fix sandbox build: The utoipa-swagger-ui crate attempts to download assets during build, which fails in the Nix sandbox. I've added fetchurl for these assets and injected the path via SWAGGER_UI_DOWNLOAD_URL.

Fix version metadata: Injected VERGEN_GIT_* environment variables to ensure tabby --version reports the correct version instead of a generic idempotent placeholder.

Changelog: https://github.com/TabbyML/tabby/releases/tag/v0.32.0

Hi @ghthor, I've updated the package and fixed the build issues in the sandbox environment. Could you please take a look when you have a moment? Thanks!

Things done
Built on platform:

[x] x86_64-linux

Tested, as applicable:

[x] Tested basic functionality of all binary files, usually in ./result/bin/.

Verified tabby --version returns 0.32.0.

Verified tabby serve starts correctly with CUDA support.

Nixpkgs Release Notes

[x] Package update: when the change is major or breaking.

[x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485360
base-commit: 8ef9500973acef24016ff6f0ed3c028796b8b473
