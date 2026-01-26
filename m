From: "atinba" <atin4@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove atinba
Date: Mon, 26 Jan 2026 08:03:15 +0000
Message-ID: <483899.patch.8a643506779d@nixpkgs.nixlore.dev>
In-Reply-To: <483899@nixpkgs.nixlore.dev>
References: <483899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483899/commits/8a643506779dfd4abcaf0777276fc45039551cb3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 5 -----
 pkgs/applications/audio/reaper/default.nix | 1 -
 pkgs/by-name/op/openboard/package.nix      | 1 -
 3 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6d98657730b8..d36a416b4dd5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2543,11 +2543,6 @@
     github = "AtilaSaraiva";
     githubId = 29521461;
   };
-  atinba = {
-    name = "Atin Bainada";
-    github = "atinba";
-    githubId = 61903527;
-  };
   atkinschang = {
     email = "atkinschang+nixpkgs@gmail.com";
     github = "AtkinsChang";
diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index ed777a442cd1..e8e44c3560d4 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -148,7 +148,6 @@ stdenv.mkDerivation rec {
       "aarch64-darwin"
     ];
     maintainers = with lib.maintainers; [
-      atinba
       ilian
       viraptor
     ];
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index 596fedb5a3b7..dc9d6fdecde4 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -98,7 +98,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://openboard.ch/";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      atinba
       fufexan
     ];
     platforms = lib.platforms.linux;
