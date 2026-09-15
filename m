From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.viser: 1.1.0 -> 1.1.1
Date: Tue, 15 Sep 2026 09:13:06 +0000
Message-ID: <563521.patch.e2483f38984c@nixpkgs.nixlore.dev>
In-Reply-To: <563521@nixpkgs.nixlore.dev>
References: <563521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563521/commits/e2483f38984c628827c636f7c3bbc37e7a0deac1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/viser/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
index 44aa8dee5c11..1ee18d1cc286 100644
--- a/pkgs/development/python-modules/viser/default.nix
+++ b/pkgs/development/python-modules/viser/default.nix
@@ -54,14 +54,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "viser";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "viser-project";
     repo = "viser";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N7Ry+KQagT/PTNsUtxVmEdKv4zgMIFOEgaYr1OwdYoM=";
+    hash = "sha256-jf1/BJpkHxt5teR0ay1YKvCdsC6QFApFPuQswPjPW4g=";
   };
 
   postPatch = ''
@@ -81,7 +81,7 @@ buildPythonPackage (finalAttrs: {
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     src = finalAttrs.src + "/src/viser/client/";
-    hash = "sha256-D96EWBs2yOHeJGsyiU+QWDP9KcteQZRQkssnNh8g//c=";
+    hash = "sha256-ebEJ4lm45L6+Dw1jh0BjciUEQWpFNGqfVMT6loIgZsk=";
   };
 
   preBuild = ''
