From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-data-flows: 1.5.2 -> 1.5.4
Date: Mon, 22 Jun 2026 15:57:36 +0000
Message-ID: <534286.patch.75007d4f9d6b@nixpkgs.nixlore.dev>
In-Reply-To: <534286@nixpkgs.nixlore.dev>
References: <534286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534286/commits/75007d4f9d6b201396cad1a08d1b115847bf040e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-data-flows/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
index 1d444e76ec38..4c86b4352435 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "netbox-data-flows";
-  version = "1.5.2";
+  version = "1.5.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Alef-Burzmali";
     repo = "netbox-data-flows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fry8AK0qgPs+QC5L2oilGSY68m1Y9KHWQ/QOzQ7B2+k=";
+    hash = "sha256-RJrS0B5MZBshSWl4ZL53kz1nK6UvUYmL8JSA4NEAzRo=";
   };
 
   build-system = [ setuptools ];
