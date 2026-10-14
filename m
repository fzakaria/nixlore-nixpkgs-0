From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nexusd: 3.3.0 -> 3.3.1
Date: Wed, 14 Oct 2026 08:30:26 +0000
Message-ID: <573935.patch.9e9144a8df31@nixpkgs.nixlore.dev>
In-Reply-To: <573935@nixpkgs.nixlore.dev>
References: <573935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573935/commits/9e9144a8df311e6b67e09f0c905054bb99e45849
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nexusd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/nexusd/package.nix b/pkgs/by-name/ne/nexusd/package.nix
index d21465dac0d7..6727a81b44b0 100644
--- a/pkgs/by-name/ne/nexusd/package.nix
+++ b/pkgs/by-name/ne/nexusd/package.nix
@@ -5,17 +5,17 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "nexusd";
-  version = "3.3.0";
+  version = "3.3.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gammazero";
     repo = "nexus";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-c9y1NplODCIz+IZlZAyzm3G75D1wawTwbB6SZXZqjXc=";
+    sha256 = "sha256-Cp7gOtvpheSsCRbTxXReA7oNdftosjwXrs8Kjd+hHro=";
   };
 
-  vendorHash = "sha256-1sZDoDcX/9upTZ8bL7l+ldsouBZVT+61RFSRaeB6Dm8=";
+  vendorHash = "sha256-3GewVMHh8CD89gBLUDhh705z0LvCtG2l46s7BpxvK/U=";
 
   subPackages = [ "nexusd" ];
 
