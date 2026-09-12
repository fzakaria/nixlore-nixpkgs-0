From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-custodian: 0.9.51.0 -> 0.9.52.0
Date: Sat, 12 Sep 2026 00:26:15 +0000
Message-ID: <562430.patch.282a532fd368@nixpkgs.nixlore.dev>
In-Reply-To: <562430@nixpkgs.nixlore.dev>
References: <562430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562430/commits/282a532fd3680b694aaefa8a8c173b196c06cde6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-custodian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-custodian/package.nix b/pkgs/by-name/cl/cloud-custodian/package.nix
index 9bbf36fc99fc..0f238944b8f0 100644
--- a/pkgs/by-name/cl/cloud-custodian/package.nix
+++ b/pkgs/by-name/cl/cloud-custodian/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cloud-custodian";
-  version = "0.9.51.0";
+  version = "0.9.52.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "cloud-custodian";
     repo = "cloud-custodian";
     tag = finalAttrs.version;
-    hash = "sha256-vL+/Sof61EkVjudwyFnYnkFi2Hggx9NFrvY8nRTaU+0=";
+    hash = "sha256-wFnw4ZVxZmkOIoefzcUtQQjy8ESuqXDskvFJ0iUWXYg=";
   };
 
   pythonRelaxDeps = [
