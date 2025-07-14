From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "plasma5Packages.kimageformats: temporarily disable libavif support"
Date: Mon, 14 Jul 2025 11:42:12 +0000
Message-ID: <425069.patch.aea1943b30dd@nixpkgs.nixlore.dev>
In-Reply-To: <425069@nixpkgs.nixlore.dev>
References: <425069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425069/commits/aea1943b30dd5b8c4b56186ad353dd35eae7b238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit e084a24b594fa6b947ea4ba5ca46668788ef4eda.
---
 pkgs/development/libraries/kde-frameworks/kimageformats.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kimageformats.nix b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
index 763e866a1c51..bc1b86099939 100644
--- a/pkgs/development/libraries/kde-frameworks/kimageformats.nix
+++ b/pkgs/development/libraries/kde-frameworks/kimageformats.nix
@@ -23,8 +23,7 @@ mkDerivation {
   buildInputs = [
     karchive
     openexr
-    # FIXME: cmake files are broken, disabled for now
-    # libavif
+    libavif
     libheif
     libjxl
     libraw
