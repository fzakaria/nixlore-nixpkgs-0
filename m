From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyliebherrhomeapi: 0.3.0 -> 0.4.1
Date: Tue, 24 Mar 2026 00:40:39 +0000
Message-ID: <502884.patch.630e4f94213d@nixpkgs.nixlore.dev>
In-Reply-To: <502884@nixpkgs.nixlore.dev>
References: <502884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502884/commits/630e4f94213d4d61646b2a755e7c55816116e998
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyliebherrhomeapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyliebherrhomeapi/default.nix b/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
index df6c3ae728ab..77071a755866 100644
--- a/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
+++ b/pkgs/development/python-modules/pyliebherrhomeapi/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyliebherrhomeapi";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mettolen";
     repo = "pyliebherrhomeapi";
     tag = finalAttrs.version;
-    hash = "sha256-J+s9oRKK2DWZV05M1bvDEBqczaJXuif4t3eOJUgrAu0=";
+    hash = "sha256-f0+2gqNLeyLP6rOAWay+T04ry21SPA79pm+prG7kJtc=";
   };
 
   build-system = [ setuptools ];
