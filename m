From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] netboxPlugins.netbox-lists: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:10 +0000
Message-ID: <531178.patch.943d883687ed@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/943d883687ed13d77b0c0f104da7ddec02a9cb11
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
index 1ea85a1d8dfb..9725281fa395 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-lists/package.nix
@@ -34,6 +34,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_lists" ];
 
+  passthru.pluginName = "netbox_lists";
+
   meta = {
     description = "NetBox plugin to generate IP and prefix lists. Integrates with Ansible, Terraform, Prometheus, Oxidized and more";
     homepage = "https://github.com/devon-mar/netbox-lists";
