From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dask-gateway: 2025.4.0 -> 2026.3.0
Date: Fri, 03 Apr 2026 09:27:23 +0000
Message-ID: <506248.patch.b278b2d847ef@nixpkgs.nixlore.dev>
In-Reply-To: <506248@nixpkgs.nixlore.dev>
References: <506248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506248/commits/b278b2d847efd6f78fa635a4bc108bae4896bc9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dask-gateway/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-gateway/default.nix b/pkgs/development/python-modules/dask-gateway/default.nix
index 10f31affc2c4..fb8ba9e00ad6 100644
--- a/pkgs/development/python-modules/dask-gateway/default.nix
+++ b/pkgs/development/python-modules/dask-gateway/default.nix
@@ -11,14 +11,14 @@
 buildPythonPackage rec {
   pname = "dask-gateway";
   # update dask-gateway lock step with dask-gateway-server
-  version = "2025.4.0";
+  version = "2026.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask";
     repo = "dask-gateway";
     tag = version;
-    hash = "sha256-Ezt5QkA21SDfuCMm+XY8d+xso8SDb4lmK/yd89Guu0Y=";
+    hash = "sha256-rSwGLJD5pGoYl4IIzBJ/hNxM+obE23VrYnrlQO1IBgw=";
   };
 
   sourceRoot = "${src.name}/dask-gateway";
