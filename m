From: "indium114" <156162907+indium114@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mindustry: 160.5 -> 160.6
Date: Wed, 07 Oct 2026 14:58:17 +0000
Message-ID: <571354.patch.e02d80951d65@nixpkgs.nixlore.dev>
In-Reply-To: <571354@nixpkgs.nixlore.dev>
References: <571354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571354/commits/e02d80951d65677e2fae238c3b884e3e606ee9a0
X-GitHub-Login: indium114
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mindustry/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mi/mindustry/package.nix b/pkgs/by-name/mi/mindustry/package.nix
index 74426ea5cec1..8aa0c6032f74 100644
--- a/pkgs/by-name/mi/mindustry/package.nix
+++ b/pkgs/by-name/mi/mindustry/package.nix
@@ -38,7 +38,7 @@
 
 let
   pname = "mindustry";
-  version = "160.5";
+  version = "160.6";
   buildVersion = makeBuildVersion version;
 
   jdk = jdk17;
@@ -48,14 +48,14 @@ let
     owner = "Anuken";
     repo = "Mindustry";
     tag = "v${version}";
-    hash = "sha256-mXcRjGdge3gdAS4+iQRymj7CClcCqcKHCY/LOX6aM90=";
+    hash = "sha256-B3pZQiaDJ4GSTsFCeCu/ENYfIxSWyyR+J/UHuKItXYI=";
   };
   Arc = fetchFromGitHub {
     name = "Arc-source";
     owner = "Anuken";
     repo = "Arc";
     tag = "v${version}";
-    hash = "sha256-eddeIEpI8EEKeZgUq/vzsFN6hMgCQZILxL18yNXynoU=";
+    hash = "sha256-sQ9QnMBqbcdVKoNLfdyUCvFsBd92f04aKystrhCfsfo=";
   };
   soloud = fetchFromGitHub {
     owner = "Anuken";
@@ -235,7 +235,7 @@ stdenv.mkDerivation {
           echo "# $dep" >> $out/bin/mindustry
         done
 
-        install -Dm644 core/assets/icons/icon_64.png $out/share/icons/hicolor/64x64/apps/mindustry.png
+        install -Dm644 core/assets/icons/icon.png $out/share/icons/hicolor/64x64/apps/mindustry.png
       '';
       installServer = ''
         install -Dm644 server/build/libs/server-release.jar $out/share/mindustry-server.jar
