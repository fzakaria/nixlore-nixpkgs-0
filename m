From: "Ben Brown" <ben@demerara.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.detect-secrets: re-enable tests which now pass
Date: Thu, 16 Jul 2026 14:57:12 +0000
Message-ID: <542611.patch.919ebdeb330c@nixpkgs.nixlore.dev>
In-Reply-To: <542611@nixpkgs.nixlore.dev>
References: <542611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542611/commits/919ebdeb330cd7c04b73a420887f4a7054514ee9
X-GitHub-Login: benjamb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/detect-secrets/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/detect-secrets/default.nix b/pkgs/development/python-modules/detect-secrets/default.nix
index 9872a632efc0..2b5e7229b48e 100644
--- a/pkgs/development/python-modules/detect-secrets/default.nix
+++ b/pkgs/development/python-modules/detect-secrets/default.nix
@@ -62,11 +62,8 @@ buildPythonPackage rec {
     "test_basic"
     "test_handles_each_path_separately"
     "test_handles_multiple_directories"
-    "test_load_and_output"
     "test_make_decisions"
-    "test_restores_line_numbers"
     "test_saves_to_baseline"
-    "test_scan_all_files"
     "test_start_halfway"
   ];
 
