From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] netboxPlugins.netbox-routing: set structuredAttrs
Date: Fri, 29 May 2026 16:51:44 +0000
Message-ID: <525645.patch.fe8b39d2cddc@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/fe8b39d2cddc3a4497c27103fc3941b6ce30bb5c
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
index f77ef60c6fd5..f13da6c54474 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-routing/package.nix
@@ -13,6 +13,7 @@ buildPythonPackage rec {
   pname = "netbox-routing";
   version = "0.4.3";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "DanSheps";
