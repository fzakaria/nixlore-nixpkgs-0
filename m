From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] element-{web-unwrapped,desktop}: update license to AGPLv3
Date: Fri, 16 Jan 2026 10:38:11 +0000
Message-ID: <480659.patch.a7e73d6aa605@nixpkgs.nixlore.dev>
In-Reply-To: <480659@nixpkgs.nixlore.dev>
References: <480659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480659/commits/a7e73d6aa605b24c291de401c021e69e52f1d656
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

or older, upstream changed licenses in:
https://github.com/element-hq/element-web/commit/85d5c2aafc8e3cc8203d8ededa12d6a45a8c6ae7
https://github.com/element-hq/element-desktop/commit/238d5e3f1b63603b1d8471d603db8617f07554f9

(cherry picked from commit 4b9156c64ee5fd76d8153308c57ef52d82b19a36)
---
 pkgs/by-name/el/element-desktop/package.nix       | 2 +-
 pkgs/by-name/el/element-web-unwrapped/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/element-desktop/package.nix b/pkgs/by-name/el/element-desktop/package.nix
index f066330834c6..cd992a4489b1 100644
--- a/pkgs/by-name/el/element-desktop/package.nix
+++ b/pkgs/by-name/el/element-desktop/package.nix
@@ -172,7 +172,7 @@ stdenv.mkDerivation (
       description = "Feature-rich client for Matrix.org";
       homepage = "https://element.io/";
       changelog = "https://github.com/element-hq/element-desktop/blob/v${finalAttrs.version}/CHANGELOG.md";
-      license = lib.licenses.asl20;
+      license = lib.licenses.agpl3Plus;
       teams = [ lib.teams.matrix ];
       platforms = electron.meta.platforms ++ lib.platforms.darwin;
       mainProgram = "element-desktop";
diff --git a/pkgs/by-name/el/element-web-unwrapped/package.nix b/pkgs/by-name/el/element-web-unwrapped/package.nix
index 850a5217a91e..0da4b2771eae 100644
--- a/pkgs/by-name/el/element-web-unwrapped/package.nix
+++ b/pkgs/by-name/el/element-web-unwrapped/package.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation (
       homepage = "https://element.io/";
       changelog = "https://github.com/element-hq/element-web/blob/v${finalAttrs.version}/CHANGELOG.md";
       teams = [ lib.teams.matrix ];
-      license = lib.licenses.asl20;
+      license = lib.licenses.agpl3Plus;
       platforms = lib.platforms.all;
     };
   }
