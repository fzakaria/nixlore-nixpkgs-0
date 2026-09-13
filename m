From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-inventory: 2.6.0 -> 2.6.1
Date: Sun, 13 Sep 2026 13:08:28 +0000
Message-ID: <562881.patch.5bd7351e983f@nixpkgs.nixlore.dev>
In-Reply-To: <562881@nixpkgs.nixlore.dev>
References: <562881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562881/commits/5bd7351e983fd3c5540076a00a6fc275ddb02e32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
index a280e7aacd84..b1420d163cfd 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-inventory";
-  version = "2.6.0";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ArnesSI";
     repo = "netbox-inventory";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NTo9WYkjY4BdE3gSkzNKxjHiWVnLQGVZQ5s8e9u3VY0=";
+    hash = "sha256-gPCFEfMD5niCbI/++CvTTEHN+BtoZx7Yihher9yjWuU=";
   };
 
   build-system = [ setuptools ];
