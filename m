From: "Gautier DI FOLCO" <foss@difolco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nanobot: init at 0.4.2
Date: Sat, 04 Jul 2026 22:47:27 +0000
Message-ID: <538524.patch.d4c8e8d9cbd8@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524/commits/d4c8e8d9cbd87e4eb530e0cbbb64c1be8216f712
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personal AI agent from HKUDS: WebUI, chat-channel integrations, tools,
memory, MCP, and SQLite-backed session history.

The WebUI is built as a separate npm derivation and staged into the
Python wheel; upstream's package-lock.json lacks most `resolved` URLs,
so a regenerated copy is vendored next to the expression. Optional
dependencies are limited to extras whose packages exist in nixpkgs.

https://github.com/HKUDS/nanobot

Assisted-by: omp (zai/glm-5.3-flash)
---
 .../manual/release-notes/rl-2611.section.md   |     2 +
 nixos/modules/module-list.nix                 |     1 +
 nixos/tests/all-tests.nix                     |     1 +
 pkgs/by-name/na/nanobot/package.nix           |   147 +
 pkgs/by-name/na/nanobot/update.sh             |    26 +
 .../na/nanobot/webui-package-lock.json        | 10917 ++++++++++++++++
 6 files changed, 11094 insertions(+)
 create mode 100644 pkgs/by-name/na/nanobot/package.nix
 create mode 100755 pkgs/by-name/na/nanobot/update.sh
 create mode 100644 pkgs/by-name/na/nanobot/webui-package-lock.json

[nixlore: this patch is 416587 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
diff --git a/pkgs/by-name/na/nanobot/update.sh b/pkgs/by-name/na/nanobot/update.sh
diff --git a/pkgs/by-name/na/nanobot/webui-package-lock.json b/pkgs/by-name/na/nanobot/webui-package-lock.json

The whole patch: https://github.com/NixOS/nixpkgs/commit/d4c8e8d9cbd87e4eb530e0cbbb64c1be8216f712.patch
