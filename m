From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] netboxPlugins.netbox-interface-synchronization: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:07 +0000
Message-ID: <531178.patch.cb88209801c0@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/cb88209801c0d800724fbf01a15ce79718226da0
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-interface-synchronization/package.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
index dc8c15c06ec7..361441f732bd 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
@@ -49,6 +49,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_interface_synchronization" ];
 
+  passthru.pluginName = "netbox_interface_synchronization";
+
   meta = {
     description = "Netbox plugin to compare and synchronize interfaces between devices and device types";
     homepage = "https://github.com/NetTech2001/netbox-interface-synchronization";
