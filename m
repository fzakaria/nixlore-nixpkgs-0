From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ome-zarr-models: 1.9.0 -> 1.9.1
Date: Wed, 02 Dec 2026 22:45:13 +0000
Message-ID: <596840.patch.53c9cb7014d9@nixpkgs.nixlore.dev>
In-Reply-To: <596840@nixpkgs.nixlore.dev>
References: <596840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596840/commits/53c9cb7014d92a0cd56ae6f10a408eddfebd822a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ome-zarr-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ome-zarr-models/default.nix b/pkgs/development/python-modules/ome-zarr-models/default.nix
index d036fb55c2bd..cf4c27cac973 100644
--- a/pkgs/development/python-modules/ome-zarr-models/default.nix
+++ b/pkgs/development/python-modules/ome-zarr-models/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ome-zarr-models";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ome-zarr-py";
     repo = "ome-zarr-models-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vDGXnDFbvXllfSb4SO1h4ubG//UvOboQ0AwCuPUF9Xs=";
+    hash = "sha256-kJA8vIb7eyQJuq0WDhJn7Z3gRzTL/KT4DU3/7YtNj9Q=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
