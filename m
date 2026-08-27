From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-custom-objects: 0.6.0 -> 0.6.1
Date: Thu, 27 Aug 2026 10:27:02 +0000
Message-ID: <557004.patch.2baf1bb3477a@nixpkgs.nixlore.dev>
In-Reply-To: <557004@nixpkgs.nixlore.dev>
References: <557004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557004/commits/2baf1bb3477aade1ba1d98269b89113f4e77364e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_6/plugins/netbox-custom-objects/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix
index 2ecfd630ce93..18ca75acb9cb 100644
--- a/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix
+++ b/pkgs/by-name/ne/netbox_4_6/plugins/netbox-custom-objects/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-custom-objects";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netboxlabs";
     repo = "netbox-custom-objects";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HnA2CJL0EOJctQpsu/G+9fULBIa8rrrYNiT0aaDw/rI=";
+    hash = "sha256-3ftZQWymD23+k29t6s6IE12JMvfGBcqaGZaFyaEWwrE=";
   };
 
   build-system = [ setuptools ];
