From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-inventory: 2.6.1 -> 2.7.1
Date: Thu, 15 Oct 2026 05:45:07 +0000
Message-ID: <574258.patch.cb9aeba86d61@nixpkgs.nixlore.dev>
In-Reply-To: <574258@nixpkgs.nixlore.dev>
References: <574258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574258/commits/cb9aeba86d615d33f5bf4404acfa24ffbfb9f189
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
index b1420d163cfd..10dec22db84b 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-inventory/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-inventory";
-  version = "2.6.1";
+  version = "2.7.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ArnesSI";
     repo = "netbox-inventory";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gPCFEfMD5niCbI/++CvTTEHN+BtoZx7Yihher9yjWuU=";
+    hash = "sha256-jN77SY9HLVc1SJpqHq8g0qGjCIvosOMeyEulYenMRE0=";
   };
 
   build-system = [ setuptools ];
