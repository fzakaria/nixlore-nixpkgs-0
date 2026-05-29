From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] netboxPlugins.netbox-documents: set structuredAttrs
Date: Fri, 29 May 2026 16:51:37 +0000
Message-ID: <525645.patch.c23ebd5041ab@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/c23ebd5041ab6bedd885920a4dbd3bcc4a65e288
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
index 61ed7df7e072..8ecb88a51ac7 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-documents/package.nix
@@ -12,6 +12,7 @@ buildPythonPackage rec {
   pname = "netbox-documents";
   version = "0.8.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "jasonyates";
