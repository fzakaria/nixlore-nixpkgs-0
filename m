From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fava: 1.30.15 -> 1.30.16
Date: Sun, 09 Aug 2026 22:20:10 +0000
Message-ID: <550920.patch.fdf98ad2046b@nixpkgs.nixlore.dev>
In-Reply-To: <550920@nixpkgs.nixlore.dev>
References: <550920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550920/commits/fdf98ad2046b888a83f85a52e5d13d8ab253d3c0
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fava/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/fava/default.nix b/pkgs/development/python-modules/fava/default.nix
index 834630c308bb..e706c0497df5 100644
--- a/pkgs/development/python-modules/fava/default.nix
+++ b/pkgs/development/python-modules/fava/default.nix
@@ -26,20 +26,20 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "fava";
-  version = "1.30.15";
+  version = "1.30.16";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "beancount";
     repo = "fava";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bU51m9B15rSdyacMbnHiOvTqJxYHGsYSJMWrEUpeP4g=";
+    hash = "sha256-TXsDfNZrqTfHZ1rH3JHPSS103ab6nxP3BOFrUQ8CQH4=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-npm-deps-${finalAttrs.version}";
     src = "${finalAttrs.src}/${finalAttrs.npmRoot}";
-    hash = "sha256-b/zldJ9qDC5D0vQeh76vMZyraXJJXrgCPdurKXXr5d8=";
+    hash = "sha256-WjdFEZqfD2rJpKs5ad7/YUlgBBrO92DGkiTp9v5PJhE=";
   };
 
   npmRoot = "frontend";
