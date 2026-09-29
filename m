From: "orange-seele" <urocissa.tw@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.3.0 -> 2.4.2
Date: Tue, 29 Sep 2026 13:49:27 +0000
Message-ID: <568268.patch.235ee264901c@nixpkgs.nixlore.dev>
In-Reply-To: <568268@nixpkgs.nixlore.dev>
References: <568268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568268/commits/235ee264901c049657c07f074e6688e237ba26b9
X-GitHub-Login: orange-seele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index 1e6036eae312..839ead279be5 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -23,14 +23,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.3.0";
+  version = "2.4.2";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-fD4mvz4zSYzyp9MCTKjYvaYMa/Hc7IRrirnF/GNF6p8=";
+    hash = "sha256-LViSvkjuur7/Dt4ZZ7GfKOs65zWO6GRmeA+f48EYrBg=";
   };
 
   nativeBuildInputs = [
