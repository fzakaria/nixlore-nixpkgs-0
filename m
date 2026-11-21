From: "Samuel Holland" <samuel@sholland.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rkbin: provide TPL_RK3576
Date: Sat, 21 Nov 2026 22:04:43 +0000
Message-ID: <591499.patch.df319d563b06@nixpkgs.nixlore.dev>
In-Reply-To: <591499@nixpkgs.nixlore.dev>
References: <591499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591499/commits/df319d563b0645d2fc06cde5569e053649c8cb20
X-GitHub-Login: smaeul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be used with buildUBoot for RK3576-based boards.
---
 pkgs/by-name/rk/rkbin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/rk/rkbin/package.nix b/pkgs/by-name/rk/rkbin/package.nix
index 984e10c9b8e0..affa1ad88037 100644
--- a/pkgs/by-name/rk/rkbin/package.nix
+++ b/pkgs/by-name/rk/rkbin/package.nix
@@ -27,6 +27,7 @@ stdenvNoCC.mkDerivation {
     BL31_RK3588 = "${rkbin}/bin/rk35/rk3588_bl31_v1.56.elf";
     TPL_RK3566 = "${rkbin}/bin/rk35/rk3566_ddr_1056MHz_v1.26.bin";
     TPL_RK3568 = "${rkbin}/bin/rk35/rk3568_ddr_1056MHz_v1.26.bin";
+    TPL_RK3576 = "${rkbin}/bin/rk35/rk3576_ddr_lp4_2112MHz_lp5_2736MHz_v1.13.bin";
     TPL_RK3588 = "${rkbin}/bin/rk35/rk3588_ddr_lp4_2112MHz_lp5_2400MHz_v1.24.bin";
   };
 
