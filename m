From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] netboxPlugins.netbox-napalm-plugin: set structuredAttrs
Date: Fri, 29 May 2026 16:51:40 +0000
Message-ID: <525645.patch.77a3a6dcfbf3@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/77a3a6dcfbf35f0cff2d4556fb79545d9ba73b59
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix       | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
index 3987de433e91..4b0bb3f76d3a 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-napalm-plugin/package.nix
@@ -12,6 +12,7 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-napalm-plugin";
   version = "0.3.4";
   pyproject = true;
+  __structuredAttrs = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
 
