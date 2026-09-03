From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-data-flows: 1.5.3 -> 1.5.4
Date: Thu, 03 Sep 2026 08:08:16 +0000
Message-ID: <559425.patch.aa0b72e49299@nixpkgs.nixlore.dev>
In-Reply-To: <559425@nixpkgs.nixlore.dev>
References: <559425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559425/commits/aa0b72e492998c9a7730196dc37ef7acf8cf4d10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
index f665277196de..79e4bfadc6af 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-data-flows";
-  version = "1.5.3";
+  version = "1.5.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Alef-Burzmali";
     repo = "netbox-data-flows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LrClGEmei1IHK/mv0MkZQnEzbH4afg46W5miMLM9a0g=";
+    hash = "sha256-RJrS0B5MZBshSWl4ZL53kz1nK6UvUYmL8JSA4NEAzRo=";
   };
 
   build-system = [ setuptools ];
