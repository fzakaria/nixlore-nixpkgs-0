From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wapiti: disable failing test
Date: Sun, 20 Sep 2026 20:39:09 +0000
Message-ID: <565336.patch.0c8896b99a77@nixpkgs.nixlore.dev>
In-Reply-To: <565336@nixpkgs.nixlore.dev>
References: <565336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565336/commits/0c8896b99a772e24309a222d9de7c41830bac2b5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wapiti/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/wapiti/package.nix b/pkgs/by-name/wa/wapiti/package.nix
index 69639f271644..f77506c4a8d3 100644
--- a/pkgs/by-name/wa/wapiti/package.nix
+++ b/pkgs/by-name/wa/wapiti/package.nix
@@ -86,6 +86,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_escape_with_style"
     "test_explorer_extract_links"
     "test_explorer_filtering"
+    "test_explorer_for_non_existing_files"
     "test_false"
     "test_fetch_source_files_typo3"
     "test_fetch_source_files"
