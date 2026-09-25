From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] pstree: remove homepage
Date: Fri, 25 Sep 2026 21:51:10 +0000
Message-ID: <566973.patch.b5316849fd48@nixpkgs.nixlore.dev>
In-Reply-To: <566973@nixpkgs.nixlore.dev>
References: <566973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566973/commits/b5316849fd48a38209e855f6583b7ce153f958fa
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pstree/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
index 9ab45b646084..334ce16f568c 100644
--- a/pkgs/by-name/ps/pstree/package.nix
+++ b/pkgs/by-name/ps/pstree/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Show the set of running processes as a tree";
-    homepage = "http://www.thp.uni-duisburg.de/pstree/";
     license = lib.licenses.gpl2;
     maintainers = [ ];
     platforms = lib.platforms.unix;
