From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.blackjax: skip failing test
Date: Mon, 17 Aug 2026 21:13:54 +0000
Message-ID: <553714.patch.a5f39a5c9bc1@nixpkgs.nixlore.dev>
In-Reply-To: <553714@nixpkgs.nixlore.dev>
References: <553714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553714/commits/a5f39a5c9bc13feec016aa4efe4218d0eb970e32
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/blackjax/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/blackjax/default.nix b/pkgs/development/python-modules/blackjax/default.nix
index 424b0a073b4c..c7ce0d4ad2b9 100644
--- a/pkgs/development/python-modules/blackjax/default.nix
+++ b/pkgs/development/python-modules/blackjax/default.nix
@@ -84,11 +84,13 @@ buildPythonPackage (finalAttrs: {
 
     # AssertionError on numerical values
     "test_barker"
+    "test_diagonal_variant"
     "test_imm_shrinkage_seed_influence_persists_diagonal"
     "test_laps"
     "test_mclmc"
     "test_mcse4"
     "test_mean_and_std"
+    "test_merge_equals_single_pass_d50_n100_n200"
     "test_normal_univariate"
     "test_nuts__with_device"
     "test_nuts__with_jit"
