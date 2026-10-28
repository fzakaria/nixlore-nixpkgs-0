From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-data-flows: 1.5.4 -> 1.6.0
Date: Wed, 28 Oct 2026 05:33:18 +0000
Message-ID: <579932.patch.4a1f295c45f5@nixpkgs.nixlore.dev>
In-Reply-To: <579932@nixpkgs.nixlore.dev>
References: <579932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579932/commits/4a1f295c45f5e144032e90a323d91e402b5514fd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
index 79e4bfadc6af..b4d3328fe1c4 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-data-flows/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-data-flows";
-  version = "1.5.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Alef-Burzmali";
     repo = "netbox-data-flows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RJrS0B5MZBshSWl4ZL53kz1nK6UvUYmL8JSA4NEAzRo=";
+    hash = "sha256-20HxlFDssPFDPzAigZwoWlqjLEvANnAYZYokE0lssfo=";
   };
 
   build-system = [ setuptools ];
