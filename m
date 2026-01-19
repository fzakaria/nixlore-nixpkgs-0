From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bolt-launcher: 0.20.6 -> 0.21.0
Date: Mon, 19 Jan 2026 16:15:06 +0000
Message-ID: <481677.patch.ab8fd318d23d@nixpkgs.nixlore.dev>
In-Reply-To: <481677@nixpkgs.nixlore.dev>
References: <481677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481677/commits/ab8fd318d23dd1fe0a120ba68c34faaa59c90855
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bolt-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 763470b3de3f..da76b504b1f0 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -37,7 +37,7 @@ in
 let
   bolt = stdenv.mkDerivation (finalAttrs: {
     pname = "bolt-launcher";
-    version = "0.20.6";
+    version = "0.21.0";
 
     src = fetchFromGitea {
       domain = "codeberg.org";
@@ -45,7 +45,7 @@ let
       repo = "Bolt";
       tag = finalAttrs.version;
       fetchSubmodules = true;
-      hash = "sha256-m0s+RNoHJ//HGTZ3zU+sW+MXM1/GcQbMbBmAJfy47W0=";
+      hash = "sha256-QQJKUCxeff56ghwP00uF4GI35vSAPWM+JphTEUfWOUo=";
     };
 
     nativeBuildInputs = [
