From: "Alexandre Ros" <alexandre-ros@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: rename user alexland7219 to alexandre-ros
Date: Fri, 06 Nov 2026 15:59:40 +0000
Message-ID: <584070.patch.a889bfb08c28@nixpkgs.nixlore.dev>
In-Reply-To: <584070@nixpkgs.nixlore.dev>
References: <584070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584070/commits/a889bfb08c28493ad34c2e9a32ffaebfb7b177bb
X-GitHub-Login: alexandre-ros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix       | 12 ++++++------
 pkgs/by-name/qu/qusb2snes/package.nix |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 537af3b32654..cd00f59bb3b3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1369,6 +1369,12 @@
     githubId = 49609151;
     name = "Popa Ioan Alexandru";
   };
+  alexandre-ros = {
+    email = "alexandre-ros@tuta.io";
+    github = "alexandre-ros";
+    githubId = 58669111;
+    name = "Alexandre Ros";
+  };
   AlexandreTunstall = {
     name = "Alex Tunstall";
     email = "alex@tunstall.xyz";
@@ -1432,12 +1438,6 @@
     githubId = 2335822;
     name = "Alexandre Esteves";
   };
-  alexland7219 = {
-    email = "alexland7219@gmail.com";
-    github = "alexland7219";
-    githubId = 58669111;
-    name = "Alexandre Ros";
-  };
   alexnabokikh = {
     email = "nabokikh@duck.com";
     github = "alexnabokikh";
diff --git a/pkgs/by-name/qu/qusb2snes/package.nix b/pkgs/by-name/qu/qusb2snes/package.nix
index 29c1842c29e7..8c16fab7d557 100644
--- a/pkgs/by-name/qu/qusb2snes/package.nix
+++ b/pkgs/by-name/qu/qusb2snes/package.nix
@@ -51,6 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     badPlatforms = lib.platforms.darwin;
     mainProgram = "QUsb2Snes";
-    maintainers = with lib.maintainers; [ alexland7219 ];
+    maintainers = with lib.maintainers; [ alexandre-ros ];
   };
 })
