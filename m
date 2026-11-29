From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aioswitcher: 6.5.0 -> 6.7.0
Date: Sun, 29 Nov 2026 09:18:52 +0000
Message-ID: <594956.patch.c3d82e093d84@nixpkgs.nixlore.dev>
In-Reply-To: <594956@nixpkgs.nixlore.dev>
References: <594956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594956/commits/c3d82e093d84ee51519d6d4dcb34b0c3ddaa0dec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioswitcher/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioswitcher/default.nix b/pkgs/development/python-modules/aioswitcher/default.nix
index 8dfd3326bb82..db9736f757e8 100644
--- a/pkgs/development/python-modules/aioswitcher/default.nix
+++ b/pkgs/development/python-modules/aioswitcher/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioswitcher";
-  version = "6.5.0";
+  version = "6.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TomerFi";
     repo = "aioswitcher";
     tag = finalAttrs.version;
-    hash = "sha256-FDRbLpeOltsIEjtWr3tZuWtxySf3DMnkh8K4L8KTxDA=";
+    hash = "sha256-4bKqqR/6qcSNz3LvowteUr/5ns1hb5Nm1/1VEF59gis=";
   };
 
   __darwinAllowLocalNetworking = true;
