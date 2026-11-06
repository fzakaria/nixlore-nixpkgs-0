From: "Connor Alecks" <git@econnah.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: update eConnah to notaclementine
Date: Fri, 06 Nov 2026 05:13:47 +0000
Message-ID: <583870.patch.40c3fe41d061@nixpkgs.nixlore.dev>
In-Reply-To: <583870@nixpkgs.nixlore.dev>
References: <583870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583870/commits/40c3fe41d061cd7056edbae3d2a7f54643d3e0a8
X-GitHub-Login: notaclementine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix              | 12 ++++++------
 pkgs/by-name/la/lazyspotify/go-librespot.nix |  2 +-
 pkgs/by-name/la/lazyspotify/package.nix      |  2 +-
 3 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4fd31087afb..218f3bc1e0c6 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -8214,12 +8214,6 @@
     github = "eclairevoyant";
     name = "éclairevoyant";
   };
-  eConnah = {
-    email = "git@econnah.uk";
-    github = "notaclementine";
-    githubId = 63052937;
-    name = "Connor Alecks";
-  };
   edanaher = {
     email = "nixos@edanaher.net";
     github = "edanaher";
@@ -21834,6 +21828,12 @@
     githubId = 30374463;
     name = "Michal S.";
   };
+  notaclementine = {
+    email = "git@econnah.uk";
+    github = "notaclementine";
+    githubId = 63052937;
+    name = "Clémentine Alecks";
+  };
   Notarin = {
     name = "Notarin Steele";
     email = "424c414e4b@gmail.com";
diff --git a/pkgs/by-name/la/lazyspotify/go-librespot.nix b/pkgs/by-name/la/lazyspotify/go-librespot.nix
index 7eff1d155b35..104a2dfb2d79 100644
--- a/pkgs/by-name/la/lazyspotify/go-librespot.nix
+++ b/pkgs/by-name/la/lazyspotify/go-librespot.nix
@@ -55,6 +55,6 @@ buildGoModule (finalAttrs: {
     description = "Librespot daemon tailored for lazyspotify";
     mainProgram = "lazyspotify-librespot";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ eConnah ];
+    maintainers = with lib.maintainers; [ notaclementine ];
   };
 })
diff --git a/pkgs/by-name/la/lazyspotify/package.nix b/pkgs/by-name/la/lazyspotify/package.nix
index 3ef806af08c2..593ca2b6f0e4 100644
--- a/pkgs/by-name/la/lazyspotify/package.nix
+++ b/pkgs/by-name/la/lazyspotify/package.nix
@@ -51,7 +51,7 @@ buildGoModule (finalAttrs: {
     mainProgram = "lazyspotify";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
-      eConnah
+      notaclementine
     ];
   };
 })
