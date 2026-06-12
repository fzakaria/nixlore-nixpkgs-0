From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] netboxPlugins.netbox-config-backup: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:01 +0000
Message-ID: <531178.patch.152aaf6dbeaa@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/152aaf6dbeaa49554b02befddea33df3e955fcbe
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-config-backup/package.nix      | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
index 9cd6ad7e3542..8538648d9ba2 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-config-backup/package.nix
@@ -42,6 +42,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_config_backup" ];
 
+  passthru.pluginName = "netbox_config_backup";
+
   meta = {
     description = "NetBox plugin for configuration backups using napalm";
     homepage = "https://github.com/DanSheps/netbox-config-backup";
