From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/14] netboxPlugins.netbox-qrcode: set structuredAttrs
Date: Fri, 29 May 2026 16:51:42 +0000
Message-ID: <525645.patch.f9901caee181@nixpkgs.nixlore.dev>
In-Reply-To: <525645@nixpkgs.nixlore.dev>
References: <525645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525645/commits/f9901caee181b9a6444abe847e67e5c941b964f7
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
index 24932bcc2a64..063894e0d9c5 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
@@ -21,6 +21,7 @@ buildPythonPackage (finalAttrs: {
   pname = "netbox-qrcode";
   version = "0.0.20";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
