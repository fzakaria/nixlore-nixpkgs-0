From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-wattwaechter: 1.3.0 -> 1.4.0
Date: Fri, 27 Nov 2026 23:25:39 +0000
Message-ID: <594380.patch.f6e480fd57d5@nixpkgs.nixlore.dev>
In-Reply-To: <594380@nixpkgs.nixlore.dev>
References: <594380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594380/commits/f6e480fd57d5dd049b4eb408bba9049207b1e700
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aio-wattwaechter/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-wattwaechter/default.nix b/pkgs/development/python-modules/aio-wattwaechter/default.nix
index ae87c5a98eed..d1933f6be71c 100644
--- a/pkgs/development/python-modules/aio-wattwaechter/default.nix
+++ b/pkgs/development/python-modules/aio-wattwaechter/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-wattwaechter";
-  version = "1.3.0";
+  version = "1.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SmartCircuits-GmbH";
     repo = "WattWaechter-PyPI";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jpLyBjgjtqFn9BNNOXs7cR4uk6y174HKjulYFf0sDj4=";
+    hash = "sha256-nFTbeN+GF9pRGiKQ+KVqHGxL2BLM9QyYcXj2u21KXE4=";
   };
 
   build-system = [ setuptools ];
