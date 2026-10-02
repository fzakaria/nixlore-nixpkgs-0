From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-custodian: 0.9.52.0 -> 0.9.53.0
Date: Fri, 02 Oct 2026 07:18:54 +0000
Message-ID: <569327.patch.a18dca6ab58d@nixpkgs.nixlore.dev>
In-Reply-To: <569327@nixpkgs.nixlore.dev>
References: <569327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569327/commits/a18dca6ab58de8fc21d1a60be773f96dc861cd01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-custodian/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/cloud-custodian/package.nix b/pkgs/by-name/cl/cloud-custodian/package.nix
index 0f238944b8f0..b8b1c0bd86b9 100644
--- a/pkgs/by-name/cl/cloud-custodian/package.nix
+++ b/pkgs/by-name/cl/cloud-custodian/package.nix
@@ -7,7 +7,7 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "cloud-custodian";
-  version = "0.9.52.0";
+  version = "0.9.53.0";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     owner = "cloud-custodian";
     repo = "cloud-custodian";
     tag = finalAttrs.version;
-    hash = "sha256-wFnw4ZVxZmkOIoefzcUtQQjy8ESuqXDskvFJ0iUWXYg=";
+    hash = "sha256-VuSuQVJcAiX28uC8iMfrv1YfD3b3TsX3TAw4SmlYXwE=";
   };
 
   pythonRelaxDeps = [
