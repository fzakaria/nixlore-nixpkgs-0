From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/20] netboxPlugins.netbox-floorplan-plugin: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:06 +0000
Message-ID: <531178.patch.cd07f02f4b38@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/cd07f02f4b38e0643c71ade43e59a7c546f7866f
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
index 0dc6c7954a4d..2ddbb9eff44a 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-floorplan-plugin/package.nix
@@ -37,6 +37,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_floorplan" ];
 
+  passthru.pluginName = "netbox_floorplan";
+
   meta = {
     description = "Netbox plugin providing floorplan mapping capability for locations and sites";
     homepage = "https://github.com/netbox-community/netbox-floorplan-plugin";
