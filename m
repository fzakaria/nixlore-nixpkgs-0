From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.botocore-stubs: 1.43.125 -> 1.43.126
Date: Mon, 09 Nov 2026 07:41:42 +0000
Message-ID: <585300.patch.4511860cf2c1@nixpkgs.nixlore.dev>
In-Reply-To: <585300@nixpkgs.nixlore.dev>
References: <585300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585300/commits/4511860cf2c19126e610adb6c07e5b83c62eb6e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index 85b7170a4cc7..8c7ce5381af6 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.43.125";
+  version = "1.43.126";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-yfWdiJSbiHS50Nu1M7SpKcqEqNgt0bWlLe29T+tqrTQ=";
+    hash = "sha256-FbFLqQZvbuxQpYYUB/7eFRtDlemGA2yNVk9LkIg1+CA=";
   };
 
   build-system = [ setuptools ];
