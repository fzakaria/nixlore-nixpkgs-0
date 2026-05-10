From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove tmountain
Date: Sun, 10 May 2026 10:34:31 +0000
Message-ID: <518646.patch.dc8b9727dba2@nixpkgs.nixlore.dev>
In-Reply-To: <518646@nixpkgs.nixlore.dev>
References: <518646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518646/commits/dc8b9727dba22194d558404497bbec2ce79827d3
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 6 ------
 pkgs/by-name/ma/maelstrom/package.nix | 2 +-
 pkgs/by-name/uc/uchess/package.nix    | 2 +-
 3 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d804af54824..9452891a06df 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27803,12 +27803,6 @@
     githubId = 3159881;
     name = "Tobias Markus";
   };
-  tmountain = {
-    email = "tinymountain@gmail.com";
-    github = "tmountain";
-    githubId = 135297;
-    name = "Travis Whitton";
-  };
   tmplt = {
     email = "v@tmplt.dev";
     github = "tmplt";
diff --git a/pkgs/by-name/ma/maelstrom/package.nix b/pkgs/by-name/ma/maelstrom/package.nix
index 3a58566d423a..6d7ba6cfb41b 100644
--- a/pkgs/by-name/ma/maelstrom/package.nix
+++ b/pkgs/by-name/ma/maelstrom/package.nix
@@ -51,6 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "maelstrom";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ tmountain ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/uc/uchess/package.nix b/pkgs/by-name/uc/uchess/package.nix
index 2091d5aa7190..3208bc3de6d2 100644
--- a/pkgs/by-name/uc/uchess/package.nix
+++ b/pkgs/by-name/uc/uchess/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     description = "Play chess against UCI engines in your terminal";
     mainProgram = "uchess";
     homepage = "https://tmountain.github.io/uchess/";
-    maintainers = with lib.maintainers; [ tmountain ];
+    maintainers = [ ];
     license = lib.licenses.mit;
   };
 })
