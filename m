From: "patternspandemic" <patternspandemic@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove patternspandemic
Date: Tue, 14 Oct 2025 22:54:33 +0000
Message-ID: <452095.patch.31ebd81a776a@nixpkgs.nixlore.dev>
In-Reply-To: <452095@nixpkgs.nixlore.dev>
References: <452095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452095/commits/31ebd81a776a96559776482b8868d7ae59b15d88
X-GitHub-Login: patternspandemic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ------
 nixos/modules/services/databases/neo4j.nix | 2 +-
 pkgs/by-name/po/ponyc/package.nix          | 1 -
 3 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 93c82e9811a3..5bf33f795348 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19852,12 +19852,6 @@
     githubId = 3074260;
     name = "Patryk Sondej";
   };
-  patternspandemic = {
-    email = "patternspandemic@live.com";
-    github = "patternspandemic";
-    githubId = 15645854;
-    name = "Brad Christensen";
-  };
   patwid = {
     email = "patrick.widmer@tbwnet.ch";
     github = "patwid";
diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index cf091ab64b90..b15f3be474b2 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -714,6 +714,6 @@ in
     };
 
   meta = {
-    maintainers = with lib.maintainers; [ patternspandemic ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/po/ponyc/package.nix b/pkgs/by-name/po/ponyc/package.nix
index d2c126c78aae..f8595316d4e3 100644
--- a/pkgs/by-name/po/ponyc/package.nix
+++ b/pkgs/by-name/po/ponyc/package.nix
@@ -164,7 +164,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd2;
     maintainers = with maintainers; [
       kamilchm
-      patternspandemic
       redvers
       numinit
     ];
