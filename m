From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nodebb: init at 4.15.1
Date: Mon, 24 Aug 2026 13:56:00 +0000
Message-ID: <556079.patch.d6a13c55b6cf@nixpkgs.nixlore.dev>
In-Reply-To: <556079@nixpkgs.nixlore.dev>
References: <556079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556079/commits/d6a13c55b6cfaaf1e74e5b1b14a3993bd317ea1b
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Community forum software. Node.js >= 22; webpack assets are built
at setup, not at install. Upstream has no lockfile (only
install/package.json), so package-lock.json is vendored and kept
in sync with `nix-update --generate-lockfile`. Extra plugins go
through `nodebb.withPackages`.

https://nodebb.org
https://github.com/NodeBB/NodeBB/releases/tag/v4.15.1

Assisted-by: Grok Build (xAI Grok 4.6)
---
 pkgs/by-name/no/nodebb/build-plugin.nix  |    21 +
 pkgs/by-name/no/nodebb/package-lock.json | 17248 +++++++++++++++++++++
 pkgs/by-name/no/nodebb/package.nix       |   120 +
 pkgs/by-name/no/nodebb/plugins.nix       |    10 +
 pkgs/by-name/no/nodebb/wrapper.nix       |    46 +
 5 files changed, 17445 insertions(+)
 create mode 100644 pkgs/by-name/no/nodebb/build-plugin.nix
 create mode 100644 pkgs/by-name/no/nodebb/package-lock.json
 create mode 100644 pkgs/by-name/no/nodebb/package.nix
 create mode 100644 pkgs/by-name/no/nodebb/plugins.nix
 create mode 100644 pkgs/by-name/no/nodebb/wrapper.nix

[nixlore: this patch is 753702 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/no/nodebb/build-plugin.nix b/pkgs/by-name/no/nodebb/build-plugin.nix
diff --git a/pkgs/by-name/no/nodebb/package-lock.json b/pkgs/by-name/no/nodebb/package-lock.json
diff --git a/pkgs/by-name/no/nodebb/package.nix b/pkgs/by-name/no/nodebb/package.nix
diff --git a/pkgs/by-name/no/nodebb/plugins.nix b/pkgs/by-name/no/nodebb/plugins.nix
diff --git a/pkgs/by-name/no/nodebb/wrapper.nix b/pkgs/by-name/no/nodebb/wrapper.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d6a13c55b6cfaaf1e74e5b1b14a3993bd317ea1b.patch
