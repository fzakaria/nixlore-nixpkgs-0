From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.botocore-stubs: 1.43.125 -> 1.43.126
Date: Sun, 08 Nov 2026 12:04:48 +0000
Message-ID: <584914.patch.8216cf8d6701@nixpkgs.nixlore.dev>
In-Reply-To: <584914@nixpkgs.nixlore.dev>
References: <584914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584914/commits/8216cf8d6701c811dfc3b0e80818540274e86ead
X-GitHub-Login: r-ryantm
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
