From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: drop revol-xut
Date: Sat, 10 Jan 2026 19:08:28 +0000
Message-ID: <478787.patch.ccdbd7886250@nixpkgs.nixlore.dev>
In-Reply-To: <478787@nixpkgs.nixlore.dev>
References: <478787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478787/commits/ccdbd78862502d21b7ff9e53429a7bb556811970
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024. Removing according to our maintainer guidelines.
---
 maintainers/maintainer-list.nix           | 7 -------
 maintainers/team-list.nix                 | 1 -
 pkgs/by-name/li/lingua-franca/package.nix | 1 -
 pkgs/by-name/we/websocketpp/package.nix   | 1 -
 4 files changed, 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29df4d5cdc6d..6d5c2e5ebacd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22256,13 +22256,6 @@
     githubId = 255667;
     name = "Linus Karl";
   };
-  revol-xut = {
-    email = "revol-xut@protonmail.com";
-    name = "Tassilo Tanneberger";
-    github = "tanneberger";
-    githubId = 32239737;
-    keys = [ { fingerprint = "91EB E870 1639 1323 642A  6803 B966 009D 57E6 9CC6"; } ];
-  };
   rexies = {
     name = "Rexiel Scarlet";
     github = "Rexcrazy804";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..eafc8e1b3d04 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -147,7 +147,6 @@ with lib.maintainers;
     members = [
       astro
       SuperSandro2000
-      revol-xut
       oxapentane
     ];
     scope = "Maintain packages used in the C3D2 hackspace";
diff --git a/pkgs/by-name/li/lingua-franca/package.nix b/pkgs/by-name/li/lingua-franca/package.nix
index a38a325153b8..fdb7b32a9e18 100644
--- a/pkgs/by-name/li/lingua-franca/package.nix
+++ b/pkgs/by-name/li/lingua-franca/package.nix
@@ -40,6 +40,5 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.bsd2;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ revol-xut ];
   };
 }
diff --git a/pkgs/by-name/we/websocketpp/package.nix b/pkgs/by-name/we/websocketpp/package.nix
index 7cdecf70d81d..01c04762d6b9 100644
--- a/pkgs/by-name/we/websocketpp/package.nix
+++ b/pkgs/by-name/we/websocketpp/package.nix
@@ -35,6 +35,5 @@ stdenv.mkDerivation rec {
     description = "C++/Boost Asio based websocket client/server library";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ revol-xut ];
   };
 }
