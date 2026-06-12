From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] netboxPlugins.netbox-security: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:17 +0000
Message-ID: <531178.patch.a42f73c11326@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/a42f73c11326712973e421f39b5dfda1ef56cfae
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
index e04649d0444a..8e58cbf3b95b 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-security/package.nix
@@ -34,6 +34,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_security" ];
 
+  passthru.pluginName = "netbox_security";
+
   meta = {
     description = "NetBox plugin covering various security and NAT related models";
     homepage = "https://github.com/andy-shady-org/netbox-security";
