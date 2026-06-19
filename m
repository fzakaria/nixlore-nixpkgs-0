From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove chaduffy
Date: Fri, 19 Jun 2026 20:18:19 +0000
Message-ID: <533415.patch.96e497ccafa1@nixpkgs.nixlore.dev>
In-Reply-To: <533415@nixpkgs.nixlore.dev>
References: <533415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533415/commits/96e497ccafa14544edc57c64f9cbb7ceaf3c5258
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix        | 6 ------
 pkgs/by-name/be/bees/package.nix       | 2 +-
 pkgs/by-name/de/desync/package.nix     | 5 +----
 pkgs/by-name/fr/freeplane/package.nix  | 2 +-
 pkgs/by-name/ov/ovh-ttyrec/package.nix | 5 +----
 5 files changed, 4 insertions(+), 16 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index d3d289df0936..deb6852c6fd7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4737,12 +4737,6 @@
     githubId = 32384814;
     name = "Nikita Mitasov";
   };
-  chaduffy = {
-    email = "charles@dyfis.net";
-    github = "charles-dyfis-net";
-    githubId = 22370;
-    name = "Charles Duffy";
-  };
   changlinli = {
     email = "mail@changlinli.com";
     github = "changlinli";
diff --git a/pkgs/by-name/be/bees/package.nix b/pkgs/by-name/be/bees/package.nix
index a3bf6614a5fb..c29b5c0545fa 100644
--- a/pkgs/by-name/be/bees/package.nix
+++ b/pkgs/by-name/be/bees/package.nix
@@ -79,6 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = "Best-Effort Extent-Same: bees finds not just identical files, but also identical extents within files that differ";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ chaduffy ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/de/desync/package.nix b/pkgs/by-name/de/desync/package.nix
index 67233b311071..54b598d367c0 100644
--- a/pkgs/by-name/de/desync/package.nix
+++ b/pkgs/by-name/de/desync/package.nix
@@ -62,9 +62,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/folbricht/desync";
     changelog = "https://github.com/folbricht/desync/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      chaduffy
-      matshch
-    ];
+    maintainers = with lib.maintainers; [ matshch ];
   };
 })
diff --git a/pkgs/by-name/fr/freeplane/package.nix b/pkgs/by-name/fr/freeplane/package.nix
index 134495debe72..b4bcec11fcec 100644
--- a/pkgs/by-name/fr/freeplane/package.nix
+++ b/pkgs/by-name/fr/freeplane/package.nix
@@ -102,7 +102,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://freeplane.org/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ chaduffy ];
+    maintainers = [ ];
     mainProgram = "freeplane";
   };
 })
diff --git a/pkgs/by-name/ov/ovh-ttyrec/package.nix b/pkgs/by-name/ov/ovh-ttyrec/package.nix
index 0c9bccfbb33d..615f3d350eee 100644
--- a/pkgs/by-name/ov/ovh-ttyrec/package.nix
+++ b/pkgs/by-name/ov/ovh-ttyrec/package.nix
@@ -29,9 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Terminal interaction recorder and player";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      chaduffy
-      zimbatm
-    ];
+    maintainers = with lib.maintainers; [ zimbatm ];
   };
 })
