From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop omasanori
Date: Sun, 27 Jul 2025 09:58:26 +0000
Message-ID: <428811.patch.ebc5946d59bf@nixpkgs.nixlore.dev>
In-Reply-To: <428811@nixpkgs.nixlore.dev>
References: <428811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428811/commits/ebc5946d59bf11c988d27151be0c33bb9ed92bcf
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    | 5 -----
 maintainers/team-list.nix          | 1 -
 pkgs/by-name/ia/iay/package.nix    | 1 -
 pkgs/by-name/km/kmscon/package.nix | 2 +-
 4 files changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 39f8ece163fa..fc5430ef7375 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18837,11 +18837,6 @@
     githubId = 9091609;
     name = "Omar Jatoi";
   };
-  omasanori = {
-    github = "omasanori";
-    githubId = 167209;
-    name = "Masanori Ogino";
-  };
   omgbebebe = {
     email = "omgbebebe@gmail.com";
     github = "omgbebebe";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 8e1dac52dfd2..ea8d2eeb52e5 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1144,7 +1144,6 @@ with lib.maintainers;
   sage = {
     members = [
       timokau
-      omasanori
       raskin
       collares
     ];
diff --git a/pkgs/by-name/ia/iay/package.nix b/pkgs/by-name/ia/iay/package.nix
index b0a03f3e89ae..8871896521b9 100644
--- a/pkgs/by-name/ia/iay/package.nix
+++ b/pkgs/by-name/ia/iay/package.nix
@@ -37,7 +37,6 @@ rustPlatform.buildRustPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       aaqaishtyaq
-      omasanori
     ];
     mainProgram = "iay";
   };
diff --git a/pkgs/by-name/km/kmscon/package.nix b/pkgs/by-name/km/kmscon/package.nix
index b0d67da025c6..6a9d1eb43b8d 100644
--- a/pkgs/by-name/km/kmscon/package.nix
+++ b/pkgs/by-name/km/kmscon/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     mainProgram = "kmscon";
     homepage = "https://www.freedesktop.org/wiki/Software/kmscon/";
     license = licenses.mit;
-    maintainers = with maintainers; [ omasanori ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
