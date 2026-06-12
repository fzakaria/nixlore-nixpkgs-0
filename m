From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/20] netboxPlugins.netbox-secrets: set passthru.pluginName
Date: Fri, 12 Jun 2026 23:03:16 +0000
Message-ID: <531178.patch.c04d755c6485@nixpkgs.nixlore.dev>
In-Reply-To: <531178@nixpkgs.nixlore.dev>
References: <531178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531178/commits/c04d755c64857a06c0631cba0cc888539397ff8e
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix
index 5ca3ac286b85..c50d64436d9f 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-secrets/package.nix
@@ -35,6 +35,8 @@ buildPythonPackage (finalAttrs: {
 
   pythonImportsCheck = [ "netbox_secrets" ];
 
+  passthru.pluginName = "netbox_secrets";
+
   meta = {
     description = "NetBox plugin to enhance secret management with encrypted storage and flexible, user-friendly features";
     homepage = "https://github.com/Onemind-Services-LLC/netbox-secrets";
