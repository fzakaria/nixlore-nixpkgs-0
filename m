From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-qrcode: 0.0.21 -> 1.0.0
Date: Sun, 06 Sep 2026 04:14:36 +0000
Message-ID: <560410.patch.3e25b6236466@nixpkgs.nixlore.dev>
In-Reply-To: <560410@nixpkgs.nixlore.dev>
References: <560410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560410/commits/3e25b62364664ff4fb9f345c55002b52c10ac77d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
index c43388e2513d..440502ad97d9 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-qrcode/package.nix
@@ -22,14 +22,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-qrcode";
-  version = "0.0.21";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-qrcode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A4qjpbfTULzS0UchUN9eX8jZmwoX/ej/18L/YAB8dKA=";
+    hash = "sha256-4BtK1//TfcNiFgw2U+S6SH58Nb/kAmFk+a/GAhQ/+SU=";
   };
 
   build-system = [ setuptools ];
