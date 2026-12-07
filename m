From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taglib: add kodi team as maintainer
Date: Mon, 07 Dec 2026 05:12:44 +0000
Message-ID: <598608.patch.ac1c6cd994fc@nixpkgs.nixlore.dev>
In-Reply-To: <598608@nixpkgs.nixlore.dev>
References: <598608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598608/commits/ac1c6cd994fc7a92883c6ad9d7b402acbdfdf72d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 57a1347d0fa4608b6a15120e840bcea9d2bf6fb7)
---
 pkgs/by-name/ta/taglib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 7c6b2fca01b5..bcb648f1e005 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       lgpl21Only
       mpl11
     ];
-    maintainers = [ ];
+    teams = [ lib.teams.kodi ];
     pkgConfigModules = [
       "taglib"
       "taglib_c"
