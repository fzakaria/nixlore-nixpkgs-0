From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snobol4: 2.3.4 -> 2.3.5
Date: Sun, 18 Oct 2026 14:43:44 +0000
Message-ID: <575628.patch.ff4d606a9e3d@nixpkgs.nixlore.dev>
In-Reply-To: <575628@nixpkgs.nixlore.dev>
References: <575628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575628/commits/ff4d606a9e3d2a6be8f5cede80dee94265f9f814
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snobol4/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snobol4/package.nix b/pkgs/by-name/sn/snobol4/package.nix
index 479170403287..299a3cc520be 100644
--- a/pkgs/by-name/sn/snobol4/package.nix
+++ b/pkgs/by-name/sn/snobol4/package.nix
@@ -17,7 +17,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snobol4";
-  version = "2.3.4";
+  version = "2.3.5";
 
   src = fetchurl {
     urls = [
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
       # fallback for when the current version is moved to the old folder
       "https://ftp.regressive.org/snobol4/old/snobol4-${finalAttrs.version}.tar.gz"
     ];
-    hash = "sha256-cC9ztBB0OL0lHrwlPTNZlPN7tAN5JCNg2Hbi3m3AP3g=";
+    hash = "sha256-BxVDFNRYvgCTax3YWSoyviXVuPwn5r8bc62pBIhuhuI=";
   };
 
   outputs = [
