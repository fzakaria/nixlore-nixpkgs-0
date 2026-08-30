From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove dduan
Date: Sun, 30 Aug 2026 19:12:47 +0000
Message-ID: <558137.patch.530b37ed458c@nixpkgs.nixlore.dev>
In-Reply-To: <558137@nixpkgs.nixlore.dev>
References: <558137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558137/commits/530b37ed458c624959c00d03c96622a4d632ccca
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 6 ------
 maintainers/team-list.nix               | 1 -
 pkgs/by-name/tr/tre-command/package.nix | 2 +-
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d748142d40ad..a557059e88c0 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6722,12 +6722,6 @@
     githubId = 25856103;
     name = "DDoSolitary";
   };
-  dduan = {
-    email = "daniel@duan.ca";
-    github = "dduan";
-    githubId = 75067;
-    name = "Daniel Duan";
-  };
   de11n = {
     email = "nixpkgs-commits@deshaw.com";
     github = "de11n";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 623d65fd51ed..b16fc6caeea7 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -757,7 +757,6 @@ with lib.maintainers;
 
   swift = {
     members = [
-      dduan
       samasaur
       stephank
     ];
diff --git a/pkgs/by-name/tr/tre-command/package.nix b/pkgs/by-name/tr/tre-command/package.nix
index f8d5f44d8b36..9c4056f71aad 100644
--- a/pkgs/by-name/tr/tre-command/package.nix
+++ b/pkgs/by-name/tr/tre-command/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tree command, improved";
     homepage = "https://github.com/dduan/tre";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.dduan ];
+    maintainers = [ ];
     mainProgram = "tre";
   };
 })
