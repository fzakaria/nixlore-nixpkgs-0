From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rotonda: 0.5.0 -> 0.6.0
Date: Tue, 10 Feb 2026 11:55:25 +0000
Message-ID: <489052.patch.caa8720aa8fd@nixpkgs.nixlore.dev>
In-Reply-To: <489052@nixpkgs.nixlore.dev>
References: <489052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489052/commits/caa8720aa8fda170d0d32af4b5b139314c251866
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rotonda/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rotonda/package.nix b/pkgs/by-name/ro/rotonda/package.nix
index 12f5ee3ba95e..31f31285c994 100644
--- a/pkgs/by-name/ro/rotonda/package.nix
+++ b/pkgs/by-name/ro/rotonda/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rotonda";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "NLnetLabs";
     repo = "rotonda";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7SVhxUpQq1CCDYNc0xza/2ixjKF8kHBSobt4S+azLQU=";
+    hash = "sha256-FsSrIkUJPotyFL2qWTYU9/a/aY1VletE8FFxqUxCvKg=";
   };
 
-  cargoHash = "sha256-4wldyvg0VOFTlM0FN/BSsyDNp5HbRumw4Lv4VEJlPfI=";
+  cargoHash = "sha256-Iuxm1Y+k00uvDedHucBRZkBGyEKoMM4feI4mvf3tzHM=";
 
   checkFlags = [
     # Broken in sandbox:
