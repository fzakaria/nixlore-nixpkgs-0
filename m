From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] blast: add maintainer
Date: Tue, 13 Jan 2026 05:23:50 +0000
Message-ID: <479574.patch.5fbd838e5c13@nixpkgs.nixlore.dev>
In-Reply-To: <479574@nixpkgs.nixlore.dev>
References: <479574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479574/commits/5fbd838e5c13994d785c985f89db853f36a32f58
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/blast/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blast/package.nix b/pkgs/by-name/bl/blast/package.nix
index 8f05cf820f71..e838649f517e 100644
--- a/pkgs/by-name/bl/blast/package.nix
+++ b/pkgs/by-name/bl/blast/package.nix
@@ -12,7 +12,6 @@
   curl,
   sqlite,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "blast";
   version = "2.17.0";
@@ -132,6 +131,9 @@ stdenv.mkDerivation (finalAttrs: {
     # Version 2.10.0 fails on Darwin
     # See https://github.com/NixOS/nixpkgs/pull/61430
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ luispedro ];
+    maintainers = with lib.maintainers; [
+      luispedro
+      mulatta
+    ];
   };
 })
