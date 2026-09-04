From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop thepuzzlemaker
Date: Fri, 04 Sep 2026 22:11:42 +0000
Message-ID: <560022.patch.bc6d96ebe717@nixpkgs.nixlore.dev>
In-Reply-To: <560022@nixpkgs.nixlore.dev>
References: <560022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560022/commits/bc6d96ebe717a3974e1884ada3f09f9bd4c9f249
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix      | 7 -------
 pkgs/by-name/va/vatprism/package.nix | 5 +----
 2 files changed, 1 insertion(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1221bc1f9104..fdfb10930ee1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28857,13 +28857,6 @@
     githubId = 11761863;
     name = "Theo Paris";
   };
-  thepuzzlemaker = {
-    name = "ThePuzzlemaker";
-    email = "tpzker@thepuzzlemaker.info";
-    github = "ThePuzzlemaker";
-    githubId = 12666617;
-    keys = [ { fingerprint = "7095 C20A 9224 3DB6 5177  07B0 968C D9D7 1C9F BB6C"; } ];
-  };
   therealansh = {
     email = "tyagiansh23@gmail.com";
     github = "therealansh";
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 6a136cb13839..b393905d5888 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -114,9 +114,6 @@ maven.buildMavenPackage rec {
     mainProgram = "vatprism";
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [
-      thepuzzlemaker
-      tahlonbrahic
-    ];
+    maintainers = with lib.maintainers; [ tahlonbrahic ];
   };
 }
