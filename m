From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] netboxPlugins.netbox-interface-synchronization: set structuredAttrs
Date: Fri, 29 May 2026 16:51:39 +0000
Message-ID: <525645.patch.2226563e5496@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/2226563e5496f15078a577c03b5a52766261a7ec
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/netbox-interface-synchronization/package.nix         | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
index 84bb803256ba..dc8c15c06ec7 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-interface-synchronization/package.nix
@@ -21,6 +21,7 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-interface-synchronization";
   version = "4.5.8";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "NetTech2001";
