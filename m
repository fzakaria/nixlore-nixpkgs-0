From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o-unwrapped: 1.37.4 -> 1.37.5
Date: Sun, 06 Dec 2026 12:42:20 +0000
Message-ID: <598299.patch.28e98cc1504d@nixpkgs.nixlore.dev>
In-Reply-To: <598299@nixpkgs.nixlore.dev>
References: <598299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598299/commits/28e98cc1504daac8fe420af2fc3bf771570e2204
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cri-o-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cri-o-unwrapped/package.nix b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
index 1c07d38adeaa..a341c95d7c8a 100644
--- a/pkgs/by-name/cr/cri-o-unwrapped/package.nix
+++ b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
@@ -17,7 +17,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "cri-o";
-  version = "1.37.4";
+  version = "1.37.5";
 
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     owner = "cri-o";
     repo = "cri-o";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vDPBVt4ToI4YEiHqSTjq1NFR6e9oz9tyi+axKmTG1Ow=";
+    hash = "sha256-D+n4118YAp+8y0Sxtl35dXivKd4zO1UWmxuYDVeAwtk=";
   };
   vendorHash = null;
 
