From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] netboxPlugins.netbox-topology-views: set structuredAttrs
Date: Fri, 29 May 2026 16:51:45 +0000
Message-ID: <525645.patch.53e34ccd1b01@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/53e34ccd1b01a3f788aae188c7af1e9c26cacfee
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-topology-views/package.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix
index 0d4e50c27496..162045f2c381 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-topology-views/package.nix
@@ -12,6 +12,7 @@ buildPythonPackage rec {
   pname = "netbox-topology-views";
   version = "4.5.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   disabled = python.pythonVersion != netbox.python.pythonVersion;
 
