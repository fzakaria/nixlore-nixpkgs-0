From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.asyauth: 0.0.23 -> 0.0.24
Date: Fri, 06 Nov 2026 09:36:07 +0000
Message-ID: <583943.patch.7c7e474c8d1c@nixpkgs.nixlore.dev>
In-Reply-To: <583943@nixpkgs.nixlore.dev>
References: <583943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583943/commits/7c7e474c8d1c75449d6c29469e817ac54727419d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/skelsec/asyauth/releases/tag/0.0.24
---
 pkgs/development/python-modules/asyauth/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyauth/default.nix b/pkgs/development/python-modules/asyauth/default.nix
index 1bf1fc0db692..40a25d298a94 100644
--- a/pkgs/development/python-modules/asyauth/default.nix
+++ b/pkgs/development/python-modules/asyauth/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage rec {
   pname = "asyauth";
-  version = "0.0.23";
+  version = "0.0.24";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NvA4TdsrYloQMzNjyv4ZDW6cntF/0Hs+KIdkGjzGJvA=";
+    hash = "sha256-/Z+BrLpBSBxl0wXFfZ4Xv8ydbUWZ1uWV2RImRUtvGx0=";
   };
 
   build-system = [ setuptools ];
