From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 3.0.3 -> 3.1.0
Date: Fri, 04 Dec 2026 05:31:45 +0000
Message-ID: <597351.patch.19230553567f@nixpkgs.nixlore.dev>
In-Reply-To: <597351@nixpkgs.nixlore.dev>
References: <597351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597351/commits/19230553567f7268d3d00594a10954b403f8bd40
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Byron/dua-cli/compare/v3.0.3...v3.1.0
Changelog: https://github.com/Byron/dua-cli/blob/v3.1.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index 852629042fe2..934cde445193 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "3.0.3";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4bGyLKD18LOfnOwIIVorvZcnxWWvsj4YJ/dvRp/CX2U=";
+    hash = "sha256-t1e6L9G65Dc1myAh7RZiROH2DMRqK4x6Si4wZT0YRk0=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-988dLATivNT7mah0Mzgfgz59RIzSgb0L9Esurw7QGfo=";
+  cargoHash = "sha256-8YUksgymPRs2oT0wlo2XZHfEXxqzSbfwEG1Qh9HfgWo=";
 
   checkFlags = [
     # Skip interactive tests
