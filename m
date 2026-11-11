From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.async-geotiff: fix build
Date: Wed, 11 Nov 2026 08:55:47 +0000
Message-ID: <586623.patch.26335b36fd7c@nixpkgs.nixlore.dev>
In-Reply-To: <586623@nixpkgs.nixlore.dev>
References: <586623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586623/commits/26335b36fd7ccd3cc7fa13303bb44daf10572d28
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/async-geotiff/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/async-geotiff/default.nix b/pkgs/development/python-modules/async-geotiff/default.nix
index 58a262644152..9d7fc811c8ca 100644
--- a/pkgs/development/python-modules/async-geotiff/default.nix
+++ b/pkgs/development/python-modules/async-geotiff/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
   };
 
   postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.8.8,<0.12.0" "uv_build>=0.8.8,<0.13.0"
+    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.8.8,<0.12.0" "uv_build>=0.8.8"
   '';
 
   build-system = [ uv-build ];
