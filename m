From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.codecarbon: 3.2.6 -> 3.2.7
Date: Tue, 19 May 2026 13:06:28 +0000
Message-ID: <521937.patch.0e21d58e9deb@nixpkgs.nixlore.dev>
In-Reply-To: <521937@nixpkgs.nixlore.dev>
References: <521937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521937/commits/0e21d58e9deb3a3f82f0f59ad5de72dc2e52ae65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/codecarbon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/codecarbon/default.nix b/pkgs/development/python-modules/codecarbon/default.nix
index 73407458e071..18357da80608 100644
--- a/pkgs/development/python-modules/codecarbon/default.nix
+++ b/pkgs/development/python-modules/codecarbon/default.nix
@@ -48,7 +48,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "codecarbon";
-  version = "3.2.6";
+  version = "3.2.7";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -56,7 +56,7 @@ buildPythonPackage (finalAttrs: {
     owner = "mlco2";
     repo = "codecarbon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Nzt+CKXnv6zvWKsFD7duguVj0AA4eWZgFUlBdIEujD8=";
+    hash = "sha256-9eec43jszRCiA6oD3T8YTXXRkrq0ESLhSwmxL4Pg9fc=";
   };
 
   build-system = [
