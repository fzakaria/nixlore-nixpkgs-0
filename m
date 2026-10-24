From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/19] pstree: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:33 +0000
Message-ID: <578179.patch.28f1205cdb3f@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/28f1205cdb3f4b8f09e7751b89e9a1b9f700a9e4
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pstree/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
index 334ce16f568c..de1f07c2ea9f 100644
--- a/pkgs/by-name/ps/pstree/package.nix
+++ b/pkgs/by-name/ps/pstree/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Show the set of running processes as a tree";
     license = lib.licenses.gpl2;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
     platforms = lib.platforms.unix;
     priority = 5; # Lower than psmisc also providing pstree on Linux platforms
     mainProgram = "pstree";
