From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/32] meshcentral: move to pkgs/by-name
Date: Mon, 26 Jan 2026 01:47:09 +0000
Message-ID: <483842.patch.67d0d3158030@nixpkgs.nixlore.dev>
In-Reply-To: <483842@nixpkgs.nixlore.dev>
References: <483842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483842/commits/67d0d31580304c93e249bce7ac621098b64a8188
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../me/meshcentral/fix-js-include-paths.patch |   31 +
 pkgs/by-name/me/meshcentral/package.json      |  144 +
 pkgs/by-name/me/meshcentral/package.nix       |   57 +
 pkgs/by-name/me/meshcentral/update.sh         |   54 +
 pkgs/by-name/me/meshcentral/yarn.lock         | 9251 +++++++++++++++++
 pkgs/tools/admin/meshcentral/default.nix      |   57 -
 .../meshcentral/fix-js-include-paths.patch    |   31 -
 pkgs/tools/admin/meshcentral/package.json     |  144 -
 pkgs/tools/admin/meshcentral/update.sh        |   54 -
 pkgs/tools/admin/meshcentral/yarn.lock        | 9251 -----------------
 pkgs/top-level/all-packages.nix               |    2 -
 11 files changed, 9537 insertions(+), 9539 deletions(-)
 create mode 100644 pkgs/by-name/me/meshcentral/fix-js-include-paths.patch
 create mode 100644 pkgs/by-name/me/meshcentral/package.json
 create mode 100644 pkgs/by-name/me/meshcentral/package.nix
 create mode 100755 pkgs/by-name/me/meshcentral/update.sh
 create mode 100644 pkgs/by-name/me/meshcentral/yarn.lock
 delete mode 100644 pkgs/tools/admin/meshcentral/default.nix
 delete mode 100644 pkgs/tools/admin/meshcentral/fix-js-include-paths.patch
 delete mode 100644 pkgs/tools/admin/meshcentral/package.json
 delete mode 100755 pkgs/tools/admin/meshcentral/update.sh
 delete mode 100644 pkgs/tools/admin/meshcentral/yarn.lock

[nixlore: this patch is 873106 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/by-name/me/meshcentral/fix-js-include-paths.patch b/pkgs/by-name/me/meshcentral/fix-js-include-paths.patch
diff --git a/pkgs/by-name/me/meshcentral/package.json b/pkgs/by-name/me/meshcentral/package.json
diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
diff --git a/pkgs/by-name/me/meshcentral/update.sh b/pkgs/by-name/me/meshcentral/update.sh
diff --git a/pkgs/by-name/me/meshcentral/yarn.lock b/pkgs/by-name/me/meshcentral/yarn.lock
diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/fix-js-include-paths.patch b/pkgs/tools/admin/meshcentral/fix-js-include-paths.patch
diff --git a/pkgs/tools/admin/meshcentral/package.json b/pkgs/tools/admin/meshcentral/package.json
diff --git a/pkgs/tools/admin/meshcentral/update.sh b/pkgs/tools/admin/meshcentral/update.sh
diff --git a/pkgs/tools/admin/meshcentral/yarn.lock b/pkgs/tools/admin/meshcentral/yarn.lock
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/67d0d31580304c93e249bce7ac621098b64a8188.patch
