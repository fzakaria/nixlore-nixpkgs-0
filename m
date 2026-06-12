From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] netboxPlugins.netbox-inventory: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:08 +0000
Message-ID: <531178.patch.9e03a6e075e8@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/9e03a6e075e8bc0be05cddf2a539cc118c5af44a
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix
index 8980785adbe9..8b9e1b725883 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-inventory/package.nix
@@ -32,6 +32,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_inventory" ];
 
+  passthru.pluginName = "netbox_inventory";
+
   meta = {
     description = "NetBox plugin to manage hardware inventory";
     homepage = "https://github.com/ArnesSI/netbox-inventory";
