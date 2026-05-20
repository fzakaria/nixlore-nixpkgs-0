From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] netboxPlugins.netbox-qrcode: 0.0.20 -> 0.0.21
Date: Wed, 20 May 2026 14:40:13 +0000
Message-ID: <522256.patch.05515f595607@nixpkgs.nixlore.dev>
In-Reply-To: <522256@nixpkgs.nixlore.dev>
References: <522256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522256/commits/05515f5956078c958206563215a28012ac0dba08
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
index 7266fd42f2e1..9ac6321a1fe8 100644
--- a/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
+++ b/pkgs/by-name/ne/netbox_4_5/plugins/netbox-qrcode/package.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "netbox-qrcode";
-  version = "0.0.20";
+  version = "0.0.21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-qrcode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7dPMpuJ2nuj9rRmVrfthD+xrEHoUaLFqDJWC6cGGCwY=";
+    hash = "sha256-A4qjpbfTULzS0UchUN9eX8jZmwoX/ej/18L/YAB8dKA=";
   };
 
   build-system = [ setuptools ];
