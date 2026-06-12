From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] netboxPlugins.netbox-napalm-plugin: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:11 +0000
Message-ID: <531178.patch.fb4fcf240dfe@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/fb4fcf240dfe15e5997ffc3c34e6c86041df4368
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
index 4b0bb3f76d3a..945998c63c31 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
@@ -43,6 +43,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_napalm_plugin" ];
 
+  passthru.pluginName = "netbox_napalm_plugin";
+
   meta = {
     description = "Netbox plugin for Napalm integration";
     homepage = "https://github.com/netbox-community/netbox-napalm-plugin";
