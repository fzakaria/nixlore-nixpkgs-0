From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dua: 3.1.0 -> 3.1.1
Date: Sat, 05 Dec 2026 00:08:18 +0000
Message-ID: <597726.patch.8b56838decfb@nixpkgs.nixlore.dev>
In-Reply-To: <597726@nixpkgs.nixlore.dev>
References: <597726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597726/commits/8b56838decfb3e7a6203cb3551f91c34cd5e733a
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Byron/dua-cli/compare/v3.1.0...v3.1.1
Changelog: https://github.com/Byron/dua-cli/blob/v3.1.1/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/du/dua/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/dua/package.nix b/pkgs/by-name/du/dua/package.nix
index 934cde445193..317c9e29196a 100644
--- a/pkgs/by-name/du/dua/package.nix
+++ b/pkgs/by-name/du/dua/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dua";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "Byron";
     repo = "dua-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t1e6L9G65Dc1myAh7RZiROH2DMRqK4x6Si4wZT0YRk0=";
+    hash = "sha256-g18Epj6X7t1sWsKhkvlZK0NPEFF3Ejwe2KCTdbEbEOE=";
     # Remove unicode file names which leads to different checksums on HFS+
     # vs. other filesystems because of unicode normalisation.
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-8YUksgymPRs2oT0wlo2XZHfEXxqzSbfwEG1Qh9HfgWo=";
+  cargoHash = "sha256-bYFkHeATs4OaHNR5sCOKEdiV3fIKezQRcVtbc5qPC3U=";
 
   checkFlags = [
     # Skip interactive tests
