From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cri-o-unwrapped: 1.37.3 -> 1.37.4
Date: Thu, 26 Nov 2026 11:55:42 +0000
Message-ID: <593587.patch.bc3017f7dc40@nixpkgs.nixlore.dev>
In-Reply-To: <593587@nixpkgs.nixlore.dev>
References: <593587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593587/commits/bc3017f7dc403086750a662cf482b57d2963391d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/cri-o-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/cri-o-unwrapped/package.nix b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
index 0d4aa6b89646..1c07d38adeaa 100644
--- a/pkgs/by-name/cr/cri-o-unwrapped/package.nix
+++ b/pkgs/by-name/cr/cri-o-unwrapped/package.nix
@@ -17,7 +17,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "cri-o";
-  version = "1.37.3";
+  version = "1.37.4";
 
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     owner = "cri-o";
     repo = "cri-o";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/L0ap+ujGp2SAyEIxFqnp3tnRgvKSkl194FYDOAfuXg=";
+    hash = "sha256-vDPBVt4ToI4YEiHqSTjq1NFR6e9oz9tyi+axKmTG1Ow=";
   };
   vendorHash = null;
 
