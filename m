From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/20] netboxPlugins.netbox-attachments: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:02:59 +0000
Message-ID: <531178.patch.3c61849fda8e@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/3c61849fda8e40324aaf8e9e8d3fbc6598f9c5c4
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-attachments/package.nix        | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
index 9eeb282dbfba..788bbc657136 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-attachments/package.nix
@@ -37,6 +37,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_attachments" ];
 
+  passthru.pluginName = "netbox_attachments";
+
   meta = {
     description = "Plugin to manage attachments for any model";
     homepage = "https://github.com/Kani999/netbox-attachments";
