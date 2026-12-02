From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mozart-api: 6.2.0.44.2 -> 6.5.0.26.0
Date: Wed, 02 Dec 2026 14:55:41 +0000
Message-ID: <596656.patch.1ad19176f31b@nixpkgs.nixlore.dev>
In-Reply-To: <596656@nixpkgs.nixlore.dev>
References: <596656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596656/commits/1ad19176f31b5852dd36a3f3f61448dcfe5104d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mozart-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mozart-api/default.nix b/pkgs/development/python-modules/mozart-api/default.nix
index 74aafcc5cd24..f6814e852371 100644
--- a/pkgs/development/python-modules/mozart-api/default.nix
+++ b/pkgs/development/python-modules/mozart-api/default.nix
@@ -18,13 +18,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mozart-api";
-  version = "6.2.0.44.2";
+  version = "6.5.0.26.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "mozart_api";
     inherit (finalAttrs) version;
-    hash = "sha256-UZE80lrcmsqNoh0Cj59Neq/W6SJVUVqySRbPp+aQI3Q=";
+    hash = "sha256-QpE6EJQzGXyHABGfItLQ2hBJ/YsSPJPa44Dd98o+L9E=";
   };
 
   build-system = [ poetry-core ];
