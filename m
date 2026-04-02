From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove _0xMRTT
Date: Thu, 02 Apr 2026 14:43:15 +0000
Message-ID: <506032.patch.6a775b0f0663@nixpkgs.nixlore.dev>
In-Reply-To: <506032@nixpkgs.nixlore.dev>
References: <506032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506032/commits/6a775b0f0663752e2746df6e2c06c2aa29f43286
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 7 -------
 pkgs/by-name/bo/boatswain/package.nix | 1 -
 pkgs/by-name/el/elastic/package.nix   | 1 -
 pkgs/by-name/sc/schemes/package.nix   | 2 +-
 4 files changed, 1 insertion(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e403dc30ee45..bc45777a35fd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -144,13 +144,6 @@
     github = "0xMillyByte";
     githubId = 48217459;
   };
-  _0xMRTT = {
-    email = "0xMRTT@proton.me";
-    name = "0xMRTT";
-    github = "0xMRTT";
-    githubId = 105598867;
-    matrix = "@0xmrtt:envs.net";
-  };
   _1000101 = {
     email = "b1000101@pm.me";
     github = "1000101";
diff --git a/pkgs/by-name/bo/boatswain/package.nix b/pkgs/by-name/bo/boatswain/package.nix
index e2d4ec4bda3a..b9cc094165ae 100644
--- a/pkgs/by-name/bo/boatswain/package.nix
+++ b/pkgs/by-name/bo/boatswain/package.nix
@@ -72,7 +72,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/World/boatswain";
     changelog = "https://gitlab.gnome.org/World/boatswain/-/releases/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ _0xMRTT ];
     teams = [ lib.teams.gnome-circle ];
     mainProgram = "boatswain";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/el/elastic/package.nix b/pkgs/by-name/el/elastic/package.nix
index 17f81a1f5530..1a748f3be70f 100644
--- a/pkgs/by-name/el/elastic/package.nix
+++ b/pkgs/by-name/el/elastic/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "app.drey.Elastic";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ _0xMRTT ];
     teams = [ lib.teams.gnome-circle ];
   };
 })
diff --git a/pkgs/by-name/sc/schemes/package.nix b/pkgs/by-name/sc/schemes/package.nix
index 4a48a06e69cd..cd7bde3dcf19 100644
--- a/pkgs/by-name/sc/schemes/package.nix
+++ b/pkgs/by-name/sc/schemes/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "schemes";
     homepage = "https://gitlab.gnome.org/chergert/schemes";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ _0xMRTT ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
