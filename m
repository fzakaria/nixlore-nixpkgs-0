From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] netboxPlugins.netbox-contextmenus: set structuredAttrs
Date: Fri, 29 May 2026 16:51:34 +0000
Message-ID: <525645.patch.758a4159ca54@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/758a4159ca54ce1fce4beb4c470eea6069f6e87b
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/netbox_4_5/plugins/netbox-contextmenus/package.nix        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
index 080824cd5fc5..0a7d57fb11e6 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-contextmenus/package.nix
@@ -11,6 +11,7 @@ buildPythonPackage rec {
   pname = "netbox-contextmenus";
   version = "1.4.14";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "PieterL75";
