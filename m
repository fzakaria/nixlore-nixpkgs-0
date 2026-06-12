From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] netboxPlugins.netbox-data-flows: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:04 +0000
Message-ID: <531178.patch.3fc045b2d009@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/3fc045b2d009934722ca10a9916108eb925d4fa2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
index 1d444e76ec38..7fbc547ae786 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-data-flows/package.nix
@@ -32,6 +32,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_data_flows" ];
 
+  passthru.pluginName = "netbox_data_flows";
+
   meta = {
     description = "NetBox plugin to document data flows between systems and applications";
     homepage = "https://github.com/Alef-Burzmali/netbox-data-flows";
