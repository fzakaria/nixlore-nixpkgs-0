From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] forgejo: 17.0.2 -> 17.0.3
Date: Thu, 10 Dec 2026 16:35:22 +0000
Message-ID: <600408.patch.29473ed4a749@nixpkgs.nixlore.dev>
In-Reply-To: <600408@nixpkgs.nixlore.dev>
References: <600408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600408/commits/29473ed4a7497f818c478c58c84b0c9ffa6ad17d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/releases/tag/v17.0.3

(cherry picked from commit ef7bce583a4cfece592f8dd846680bba6862ed8c)
---
 pkgs/by-name/fo/forgejo/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index f48ab91bdf7f..c2443110c169 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,8 +1,8 @@
 import ./generic.nix {
-  version = "17.0.2";
-  hash = "sha256-IKC/Pw4LyKC5xXlcaGuCMMsnojMIpQXvXX75bbLpVPI=";
-  npmDepsHash = "sha256-AkDV0GPdoqjnvrDkMHn6VJVYVGIwvuPk5dv/HxUHD8Q=";
-  vendorHash = "sha256-clgLfIfTLdy61casS11MifItA7o+Sp24Bq7093Fw4xY=";
+  version = "17.0.3";
+  hash = "sha256-G5mom6auVdi5iBV0AWiPHJBUhqa3fmGMBrtkTMU7fz0=";
+  npmDepsHash = "sha256-DpKuQ+jVijX0BdldFjkS+8nseJ5DXR4xw+PHGBwHKLQ=";
+  vendorHash = "sha256-HRjGncX8oOLqF4+fohgfDx8NPjtW9YzBFsL0JbEfG/E=";
   lts = false;
   nixUpdateExtraArgs = [
     "--override-filename"
