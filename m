From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.compressed-tensors: disable broken test on Darwin (cuda not available)
Date: Thu, 05 Nov 2026 08:14:09 +0000
Message-ID: <583510.patch.593c2617d0db@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/593c2617d0dbcbfc3c952ca98cd5648af56ced01
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/compressed-tensors/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 9fa518a4a147..33b5fea6eb02 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -121,11 +121,11 @@ buildPythonPackage (finalAttrs: {
     "test_narrow_match_true_child_only"
     "test_narrow_match_with_explicit_module_argument"
     "test_no_mtp_tensors_raises"
+    "test_pack_fp4_non_contiguous"
     "test_pack_fp4_to_uint8"
     "test_parameter_and_module_consistency"
     "test_random_matrix_device_handling"
     "test_single_shard_dest_creates_index"
-
     # Float8_e4m3fn errors
     "test_compressed_model_inference_with_hook"
     "test_quantize_dequantize_matches_sequential"
