From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/20] netboxPlugins.netbox-plugin-prometheus-sd: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:12 +0000
Message-ID: <531178.patch.34b1167e1f7c@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/34b1167e1f7ca4b8d11cb6104eea69b278ec53d2
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix  | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
index a6b0084eb39c..77558279e0bc 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-plugin-prometheus-sd/package.nix
@@ -47,6 +47,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_prometheus_sd" ];
 
+  passthru.pluginName = "netbox_prometheus_sd";
+
   meta = {
     description = "Netbox plugin to provide Netbox entires to Prometheus HTTP service discovery";
     homepage = "https://github.com/FlxPeters/netbox-plugin-prometheus-sd";
