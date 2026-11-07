From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.botocore-stubs: 1.43.124 -> 1.43.125
Date: Sat, 07 Nov 2026 09:33:20 +0000
Message-ID: <584350.patch.1b026bfff444@nixpkgs.nixlore.dev>
In-Reply-To: <584350@nixpkgs.nixlore.dev>
References: <584350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584350/commits/1b026bfff4444d7949a94ffd7d66b5703dedda39
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore-stubs/default.nix b/pkgs/development/python-modules/botocore-stubs/default.nix
index a69dafd9b7dd..85b7170a4cc7 100644
--- a/pkgs/development/python-modules/botocore-stubs/default.nix
+++ b/pkgs/development/python-modules/botocore-stubs/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "botocore-stubs";
-  version = "1.43.124";
+  version = "1.43.125";
   pyproject = true;
 
   src = fetchPypi {
     pname = "botocore_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-MeCFFspR0Fs82/QQr5THCESwm5n4k9QZrH0dIGXwCe4=";
+    hash = "sha256-yfWdiJSbiHS50Nu1M7SpKcqEqNgt0bWlLe29T+tqrTQ=";
   };
 
   build-system = [ setuptools ];
