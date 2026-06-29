From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydeprecate: 0.9.0 -> 0.14.0
Date: Mon, 29 Jun 2026 05:48:43 +0000
Message-ID: <536542.patch.4b1f95f6f99d@nixpkgs.nixlore.dev>
In-Reply-To: <536542@nixpkgs.nixlore.dev>
References: <536542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536542/commits/4b1f95f6f99dd8b1e367eee7c33d38cd36659d98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydeprecate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydeprecate/default.nix b/pkgs/development/python-modules/pydeprecate/default.nix
index 962cb0467a85..0a6fad42fc95 100644
--- a/pkgs/development/python-modules/pydeprecate/default.nix
+++ b/pkgs/development/python-modules/pydeprecate/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyDeprecate";
-  version = "0.9.0";
+  version = "0.14.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -33,7 +33,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Borda";
     repo = "pyDeprecate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M3h5m+MqUYl8902YUqKqPfLpZXF3yQjlXP8f0ehnHds=";
+    hash = "sha256-LGDSv934XvL8ShXECn6TFB+Jw8vE9NVhXxpiFpjr+uk=";
   };
 
   build-system = [
