From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ggshield: 1.53.0 -> 1.54.0
Date: Fri, 28 Aug 2026 14:22:16 +0000
Message-ID: <557402.patch.3297d2ccc676@nixpkgs.nixlore.dev>
In-Reply-To: <557402@nixpkgs.nixlore.dev>
References: <557402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557402/commits/3297d2ccc6768c8bc31720b7c7d6bd2194446ae5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/GitGuardian/ggshield/blob/v1.54.0/CHANGELOG.md
---
 pkgs/by-name/gg/ggshield/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gg/ggshield/package.nix b/pkgs/by-name/gg/ggshield/package.nix
index 7332b8404aac..29500d815558 100644
--- a/pkgs/by-name/gg/ggshield/package.nix
+++ b/pkgs/by-name/gg/ggshield/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "ggshield";
-  version = "1.53.0";
+  version = "1.54.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GitGuardian";
     repo = "ggshield";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1LyO5zcd5ueiWSZcwel5JqhdS9UKtESoNxYyY9z+Rbc=";
+    hash = "sha256-8U8kY8IiYM1NXL30cRHrh3Sy5UWIiS8eATKhiugHVik=";
   };
 
   pythonRelaxDeps = true;
@@ -42,6 +42,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     rich
     sigstore
     tomli
+    tomlkit
     truststore
     typing-extensions
     unearth
@@ -89,6 +90,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "test_get_file_sha_in_ref"
     # Generated hooks config references pytest binary, instead of ggshield CLI. Odd!
     "test_install_cursor_local_fresh"
+    "test_install_vibe_global"
   ];
 
   meta = {
