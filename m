From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openlinkhub: 0.9.3 -> 0.9.4
Date: Tue, 10 Nov 2026 12:10:18 +0000
Message-ID: <586059.patch.b8430434a88a@nixpkgs.nixlore.dev>
In-Reply-To: <586059@nixpkgs.nixlore.dev>
References: <586059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586059/commits/b8430434a88a21a8f51fb8b232e29d5355d91a87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openlinkhub/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openlinkhub/package.nix b/pkgs/by-name/op/openlinkhub/package.nix
index a94c50cd7c4c..61655145d8c1 100644
--- a/pkgs/by-name/op/openlinkhub/package.nix
+++ b/pkgs/by-name/op/openlinkhub/package.nix
@@ -11,17 +11,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "openlinkhub";
-  version = "0.9.3";
+  version = "0.9.4";
 
   src = fetchFromGitHub {
     owner = "jurkovic-nikola";
     repo = "OpenLinkHub";
     tag = finalAttrs.version;
-    hash = "sha256-eKguWIXJP0LgFu2qDMThZaH5n1x6PCVibngV83TUYlU=";
+    hash = "sha256-nhuWsTm1tfIHoz6zd2FiDtqdWjrp08LV3iTAl2X6dbs=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-d0tA2XVDF/PzmBKqBSjfKJ3C3Lt0gMi3i2bx5LKRgj8=";
+  vendorHash = "sha256-xpkrBPV7RoSGpptvVSFip4Mgb9w2hOQE9y33v9InB+E=";
 
   nativeBuildInputs = [ pkg-config ];
 
