From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove bergey
Date: Mon, 28 Sep 2026 17:49:15 +0000
Message-ID: <567962.patch.f3ff0e928cfc@nixpkgs.nixlore.dev>
In-Reply-To: <567962@nixpkgs.nixlore.dev>
References: <567962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567962/commits/f3ff0e928cfc75c8ca4c861d4a0f04073f3996ff
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     | 6 ------
 pkgs/by-name/ar/arduino-core-unwrapped/package.nix  | 1 -
 pkgs/by-name/gy/gyre-fonts/package.nix              | 2 +-
 pkgs/by-name/le/league-of-moveable-type/package.nix | 1 -
 pkgs/by-name/na/nafees/package.nix                  | 2 +-
 5 files changed, 2 insertions(+), 10 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 356b6ef2a6c7..52b79c9d1306 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3639,12 +3639,6 @@
     githubId = 20448408;
     keys = [ { fingerprint = "D446 E58D 87A0 31C7 EC15  88D7 B461 2924 45C6 E696"; } ];
   };
-  bergey = {
-    email = "bergey@teallabs.org";
-    github = "bergey";
-    githubId = 251106;
-    name = "Daniel Bergey";
-  };
   bergkvist = {
     email = "tobias@bergkv.ist";
     github = "bergkvist";
diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
index bf5592a1b77c..ffa2e6902cdc 100644
--- a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
+++ b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
@@ -301,7 +301,6 @@ stdenv.mkDerivation rec {
       auntie
       robberer
       bjornfor
-      bergey
     ];
   };
 }
diff --git a/pkgs/by-name/gy/gyre-fonts/package.nix b/pkgs/by-name/gy/gyre-fonts/package.nix
index fad37668b565..7458b0c07486 100644
--- a/pkgs/by-name/gy/gyre-fonts/package.nix
+++ b/pkgs/by-name/gy/gyre-fonts/package.nix
@@ -35,6 +35,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.gust.org.pl/projects/e-foundry/tex-gyre/index_html#Readings";
     license = lib.licenses.lppl13c;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bergey ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/le/league-of-moveable-type/package.nix b/pkgs/by-name/le/league-of-moveable-type/package.nix
index 9aad3daec041..7634feee2f99 100644
--- a/pkgs/by-name/le/league-of-moveable-type/package.nix
+++ b/pkgs/by-name/le/league-of-moveable-type/package.nix
@@ -60,7 +60,6 @@ symlinkJoin {
 
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
-      bergey
       minijackson
     ];
   };
diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
index a2e8bb096ede..c58b6949c47c 100644
--- a/pkgs/by-name/na/nafees/package.nix
+++ b/pkgs/by-name/na/nafees/package.nix
@@ -66,6 +66,6 @@ stdenv.mkDerivation {
       url = "https://www.cle.org.pk/software/license/Nafees_Pakistani_Naskh_License.html";
     };
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bergey ];
+    maintainers = [ ];
   };
 }
