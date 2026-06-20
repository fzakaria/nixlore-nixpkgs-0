From: "Azalea Colburn" <azaleacolburn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright-driver: 1.60.0 -> 1.61.0
Date: Sat, 20 Jun 2026 00:40:33 +0000
Message-ID: <533464.patch.0ec45d702e75@nixpkgs.nixlore.dev>
In-Reply-To: <533464@nixpkgs.nixlore.dev>
References: <533464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533464/commits/0ec45d702e7512023251afd4043bed10c16c7437
X-GitHub-Login: azaleacolburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/playwright/driver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/web/playwright/driver.nix b/pkgs/development/web/playwright/driver.nix
index 6649955735ca..fcfc3e0c02ee 100644
--- a/pkgs/development/web/playwright/driver.nix
+++ b/pkgs/development/web/playwright/driver.nix
@@ -19,13 +19,13 @@ let
   throwSystem = throw "Unsupported system: ${system}";
   browsersJSON = (lib.importJSON ./browsers.json).browsers;
 
-  version = "1.60.0";
+  version = "1.61.0";
 
   src = fetchFromGitHub {
     owner = "Microsoft";
     repo = "playwright";
     rev = "v${version}";
-    hash = "sha256-jtQHyphdZsS8hf7uhe9zrx16Uf+kgLLha6dTCsCTT/8=";
+    hash = "sha256-iQvGMLLIuKJNOTX6kdJUPgYpuSAWiZsskTwqDF8ZjWE=";
   };
 
   playwright = buildNpmPackage {
@@ -33,7 +33,7 @@ let
     inherit version src;
 
     sourceRoot = "${src.name}"; # update.sh depends on sourceRoot presence
-    npmDepsHash = "sha256-K1bCDURaq2+kaqGQcOL1tD6tQt/37pyDFWq2njUVNS4=";
+    npmDepsHash = "sha256-IMcrDkK6CmYfMBd+0vslK1iy2qxyFnaZcptR4H789tk=";
 
     nativeBuildInputs = [
       cacert
