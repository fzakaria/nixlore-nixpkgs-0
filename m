From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meshcentral: 1.2.0 -> 1.3.1
Date: Thu, 12 Nov 2026 16:08:42 +0000
Message-ID: <587256.patch.dc093281814d@nixpkgs.nixlore.dev>
In-Reply-To: <587256@nixpkgs.nixlore.dev>
References: <587256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587256/commits/dc093281814d911ab1444a22a9e591bb11dc48c6
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Ylianst/MeshCentral/releases/tag/1.3.1
---
 .../fix-module-version-check.patch            |   10 +
 .../me/meshcentral/optionalDependencies.patch | 7614 +++++------------
 pkgs/by-name/me/meshcentral/package.nix       |   12 +-
 3 files changed, 2324 insertions(+), 5312 deletions(-)
 create mode 100644 pkgs/by-name/me/meshcentral/fix-module-version-check.patch

[nixlore: this patch is 438981 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/me/meshcentral/fix-module-version-check.patch b/pkgs/by-name/me/meshcentral/fix-module-version-check.patch
diff --git a/pkgs/by-name/me/meshcentral/optionalDependencies.patch b/pkgs/by-name/me/meshcentral/optionalDependencies.patch
diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dc093281814d911ab1444a22a9e591bb11dc48c6.patch
