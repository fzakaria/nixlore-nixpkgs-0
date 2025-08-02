From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perses: 0.51.1 -> 0.52.0-beta.0
Date: Sat, 02 Aug 2025 17:19:25 +0000
Message-ID: <430422.patch.c3efd4744de1@nixpkgs.nixlore.dev>
In-Reply-To: <430422@nixpkgs.nixlore.dev>
References: <430422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430422/commits/c3efd4744de186060dcf15f20c0616d87ee6ced6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/perses/package.nix |  8 ++++----
 pkgs/by-name/pe/perses/plugins.nix | 12 ++++++------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pe/perses/package.nix b/pkgs/by-name/pe/perses/package.nix
index 969f6fc6a2fd..77620fc034c2 100644
--- a/pkgs/by-name/pe/perses/package.nix
+++ b/pkgs/by-name/pe/perses/package.nix
@@ -25,13 +25,13 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "perses";
-  version = "0.51.1";
+  version = "0.52.0-beta.0";
 
   src = fetchFromGitHub {
     owner = "perses";
     repo = "perses";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZijrDYG/HFPBOLEFqMDzoWhRoo/GiHr0dpjhKBJRAH8=";
+    hash = "sha256-GvlXTeIAuR9O7HRrvFs/kRBYsPAmefI0lxqQrAeoP0E=";
   };
 
   outputs = [
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
     inherit (finalAttrs) version src;
     pname = "${finalAttrs.pname}-ui";
     sourceRoot = "${finalAttrs.src.name}/${finalAttrs.npmRoot}";
-    hash = "sha256-yBkdqOLAopEHcS4rbOUL3bLxy27l/gm60nICsL9zigk=";
+    hash = "sha256-HELBk3ALmnASYxpKq4zNRVzVVzHZmda0icC8jvw0ki4=";
   };
 
   npmRoot = "ui";
@@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
     preBuild = null;
   };
 
-  vendorHash = "sha256-FfT3z48JaOiUTsVMmcbJdFJesO7cIMkYt/0gQ0jHh8I=";
+  vendorHash = "sha256-8NkaY9X7GnGkJ3ycLs4Lpas8W57sTwliWuRrFZfiaMg=";
 
   ldflags = [
     "-s"
diff --git a/pkgs/by-name/pe/perses/plugins.nix b/pkgs/by-name/pe/perses/plugins.nix
index 884dcce6970d..9bb2147a7b2a 100644
--- a/pkgs/by-name/pe/perses/plugins.nix
+++ b/pkgs/by-name/pe/perses/plugins.nix
@@ -62,9 +62,9 @@
     hash = "sha256-X/W2vSBddGHbEXzBW2MDxMwSMfVweSi5MtztXTURne8=";
   };
   "Tempo" = {
-    version = "0.51.0-rc.3";
-    url = "https://github.com/perses/plugins/releases/download/tempo/v0.51.0-rc.3/Tempo-0.51.0-rc.3.tar.gz";
-    hash = "sha256-oy2jBdZzf86G8+6wFkFPKiOj2yyYpUD1nVSGwou9vxg=";
+    version = "0.52.0";
+    url = "https://github.com/perses/plugins/releases/download/tempo/v0.52.0/Tempo-0.52.0.tar.gz";
+    hash = "sha256-00QEcaLWgG5WPr2n/XJQEwE4dOvfY//XZb/XPU4nd2w=";
   };
   "TimeSeriesChart" = {
     version = "0.9.1";
@@ -82,8 +82,8 @@
     hash = "sha256-PeCR0Oe8V8dBQMjPtU6xo5hpZJIXXPyXPfOtAMp2CjU=";
   };
   "TracingGanttChart" = {
-    version = "0.7.0";
-    url = "https://github.com/perses/plugins/releases/download/tracingganttchart/v0.7.0/TracingGanttChart-0.7.0.tar.gz";
-    hash = "sha256-satiNlwzbHdgrHgfWs99lUCXt4tsKi/K2ON1/NNFyGU=";
+    version = "0.8.0";
+    url = "https://github.com/perses/plugins/releases/download/tracingganttchart/v0.8.0/TracingGanttChart-0.8.0.tar.gz";
+    hash = "sha256-SKy9XM5vrfnJCod6gnTVpHqPoE/EkacihCunakG9HKM=";
   };
 }
