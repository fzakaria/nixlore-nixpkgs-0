From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ome-zarr-models: 1.8.1 -> 1.9.0
Date: Tue, 10 Nov 2026 22:43:46 +0000
Message-ID: <586443.patch.672cece2113c@nixpkgs.nixlore.dev>
In-Reply-To: <586443@nixpkgs.nixlore.dev>
References: <586443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586443/commits/672cece2113c8062784af19ebc32c19bb5b76d6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ome-zarr-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ome-zarr-models/default.nix b/pkgs/development/python-modules/ome-zarr-models/default.nix
index ac3bc9424bbe..d036fb55c2bd 100644
--- a/pkgs/development/python-modules/ome-zarr-models/default.nix
+++ b/pkgs/development/python-modules/ome-zarr-models/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ome-zarr-models";
-  version = "1.8.1";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ome-zarr-py";
     repo = "ome-zarr-models-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yC62hrlv3OOSXp6c3et3ZRa51iMHQkyXv1W7eyJCxlM=";
+    hash = "sha256-vDGXnDFbvXllfSb4SO1h4ubG//UvOboQ0AwCuPUF9Xs=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
