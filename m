From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop maaslalani
Date: Fri, 23 Jan 2026 15:24:13 +0000
Message-ID: <483101.patch.d14502c53024@nixpkgs.nixlore.dev>
In-Reply-To: <483101@nixpkgs.nixlore.dev>
References: <483101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483101/commits/d14502c53024cd16db65cfaee0eb8a8fa33ea221
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix          | 6 ------
 pkgs/by-name/ch/charm-freeze/package.nix | 1 -
 pkgs/by-name/gu/gum/package.nix          | 1 -
 pkgs/by-name/na/nap/package.nix          | 1 -
 pkgs/by-name/po/pom/package.nix          | 1 -
 pkgs/by-name/po/pop/package.nix          | 1 -
 pkgs/by-name/re/revive/package.nix       | 2 +-
 pkgs/by-name/sl/slides/package.nix       | 2 +-
 pkgs/by-name/vh/vhs/package.nix          | 2 +-
 9 files changed, 3 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b427298afe7b..90afeff354d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15766,12 +15766,6 @@
     githubId = 36235154;
     name = "Sean Haugh";
   };
-  maaslalani = {
-    email = "maaslalani0@gmail.com";
-    github = "maaslalani";
-    githubId = 42545625;
-    name = "Maas Lalani";
-  };
   mabster314 = {
     name = "Max Haland";
     email = "max@haland.org";
diff --git a/pkgs/by-name/ch/charm-freeze/package.nix b/pkgs/by-name/ch/charm-freeze/package.nix
index c6e45464d7ec..de822cc5c41b 100644
--- a/pkgs/by-name/ch/charm-freeze/package.nix
+++ b/pkgs/by-name/ch/charm-freeze/package.nix
@@ -31,7 +31,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       caarlos0
-      maaslalani
     ];
   };
 }
diff --git a/pkgs/by-name/gu/gum/package.nix b/pkgs/by-name/gu/gum/package.nix
index 20858d53c588..855fd641e1c4 100644
--- a/pkgs/by-name/gu/gum/package.nix
+++ b/pkgs/by-name/gu/gum/package.nix
@@ -49,7 +49,6 @@ buildGoModule rec {
     changelog = "https://github.com/charmbracelet/gum/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      maaslalani
       savtrip
     ];
     mainProgram = "gum";
diff --git a/pkgs/by-name/na/nap/package.nix b/pkgs/by-name/na/nap/package.nix
index 264cb884af5f..5edb9a7c51ad 100644
--- a/pkgs/by-name/na/nap/package.nix
+++ b/pkgs/by-name/na/nap/package.nix
@@ -26,7 +26,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       phdcybersec
-      maaslalani
     ];
   };
 }
diff --git a/pkgs/by-name/po/pom/package.nix b/pkgs/by-name/po/pom/package.nix
index 58954a774441..ad372e1c5582 100644
--- a/pkgs/by-name/po/pom/package.nix
+++ b/pkgs/by-name/po/pom/package.nix
@@ -28,7 +28,6 @@ buildGoModule rec {
     homepage = "https://github.com/maaslalani/pom";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      maaslalani
       redyf
     ];
     mainProgram = "pom";
diff --git a/pkgs/by-name/po/pop/package.nix b/pkgs/by-name/po/pop/package.nix
index b8be704a790d..b2ea001d7626 100644
--- a/pkgs/by-name/po/pop/package.nix
+++ b/pkgs/by-name/po/pop/package.nix
@@ -47,7 +47,6 @@ buildGoModule rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       caarlos0
-      maaslalani
     ];
     mainProgram = "pop";
   };
diff --git a/pkgs/by-name/re/revive/package.nix b/pkgs/by-name/re/revive/package.nix
index 033bf06de470..aafeefe23344 100644
--- a/pkgs/by-name/re/revive/package.nix
+++ b/pkgs/by-name/re/revive/package.nix
@@ -53,6 +53,6 @@ buildGoModule rec {
     mainProgram = "revive";
     homepage = "https://revive.run";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ maaslalani ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sl/slides/package.nix b/pkgs/by-name/sl/slides/package.nix
index c38e05b10e46..d700b0de6d67 100644
--- a/pkgs/by-name/sl/slides/package.nix
+++ b/pkgs/by-name/sl/slides/package.nix
@@ -35,7 +35,7 @@ buildGoModule rec {
     homepage = "https://github.com/maaslalani/slides";
     changelog = "https://github.com/maaslalani/slides/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ maaslalani ];
+    maintainers = [ ];
     mainProgram = "slides";
   };
 }
diff --git a/pkgs/by-name/vh/vhs/package.nix b/pkgs/by-name/vh/vhs/package.nix
index 518f31d2d782..b7108579d106 100644
--- a/pkgs/by-name/vh/vhs/package.nix
+++ b/pkgs/by-name/vh/vhs/package.nix
@@ -60,6 +60,6 @@ buildGoModule rec {
     homepage = "https://github.com/charmbracelet/vhs";
     changelog = "https://github.com/charmbracelet/vhs/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ maaslalani ];
+    maintainers = [ ];
   };
 }
