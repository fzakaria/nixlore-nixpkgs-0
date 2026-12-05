From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.djangoql: 0.19.1 -> 0.19.2
Date: Sat, 05 Dec 2026 14:07:45 +0000
Message-ID: <597941.patch.8909cd8fdbea@nixpkgs.nixlore.dev>
In-Reply-To: <597941@nixpkgs.nixlore.dev>
References: <597941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597941/commits/8909cd8fdbea1fb2ddd8ea7db3ab1f99cf41dcba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/djangoql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/djangoql/default.nix b/pkgs/development/python-modules/djangoql/default.nix
index 3204f1ba6bf6..303dac3efea6 100644
--- a/pkgs/development/python-modules/djangoql/default.nix
+++ b/pkgs/development/python-modules/djangoql/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "djangoql";
-  version = "0.19.1";
+  version = "0.19.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-vOCdUoV4V7InRPkyQfFtXGKhsRing04civoUvruWTu4=";
+    hash = "sha256-cVaaQoTLQranbcMCaQS1V+kacjHX4RfNlbd8GlClLTM=";
   };
 
   build-system = [ setuptools ];
