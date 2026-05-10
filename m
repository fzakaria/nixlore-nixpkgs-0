From: "panicrune" <panicrune@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: taliyahwebb -> panicrune
Date: Sun, 10 May 2026 21:01:23 +0000
Message-ID: <518850.patch.0554905c9e13@nixpkgs.nixlore.dev>
In-Reply-To: <518850@nixpkgs.nixlore.dev>
References: <518850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518850/commits/0554905c9e131aa811165d4deae6c3871a56c6ca
X-GitHub-Login: panicrune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix         | 12 ++++++------
 pkgs/by-name/dr/dragon-drop/package.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8d804af54824..58a9a1b511cc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20959,6 +20959,12 @@
     githubId = 79252025;
     name = "Nicolas Benes";
   };
+  panicrune = {
+    email = "panicrune@tutamail.com";
+    github = "panicrune";
+    githubId = 161863235;
+    name = "panicrune";
+  };
   panky = {
     email = "dev@pankajraghav.com";
     github = "Panky-codes";
@@ -26852,12 +26858,6 @@
       }
     ];
   };
-  taliyahwebb = {
-    email = "taliyahmail@proton.me";
-    github = "taliyahwebb";
-    githubId = 161863235;
-    name = "Taliyah Webb";
-  };
   talkara = {
     email = "taito.horiuchi@relexsolutions.com";
     github = "talkara";
diff --git a/pkgs/by-name/dr/dragon-drop/package.nix b/pkgs/by-name/dr/dragon-drop/package.nix
index 9a3f5a7e64a2..a0ddcb95e703 100644
--- a/pkgs/by-name/dr/dragon-drop/package.nix
+++ b/pkgs/by-name/dr/dragon-drop/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       das_j
-      taliyahwebb
+      panicrune
     ];
     mainProgram = "dragon-drop";
     platforms = lib.platforms.linux;
