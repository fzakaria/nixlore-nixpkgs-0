From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] aws-lc: 5.12.0 -> 5.13.0
Date: Sat, 07 Nov 2026 14:11:13 +0000
Message-ID: <584503.patch.cf5a42383ddc@nixpkgs.nixlore.dev>
In-Reply-To: <584503@nixpkgs.nixlore.dev>
References: <584503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584503/commits/cf5a42383ddce2c79d1dca41e23149c61bcf17c2
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/aws/aws-lc/releases/tag/v5.13.0
diff: https://github.com/aws/aws-lc/compare/v5.12.0...v5.13.0
---
 pkgs/by-name/aw/aws-lc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix
index e34bc4a76cf2..522f6e7ad577 100644
--- a/pkgs/by-name/aw/aws-lc/package.nix
+++ b/pkgs/by-name/aw/aws-lc/package.nix
@@ -44,7 +44,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "aws-lc";
-  version = "5.12.0";
+  version = "5.13.0";
 
   patches = [
     ./fix-dynamic-loading-test.patch
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "aws";
     repo = "aws-lc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O+0UG6Zk6U9b73B9qDSZ9aC32WL1anJIgH0TRgVpONI=";
+    hash = "sha256-O7wghkubdB9RoIOH9cKvpTqk1rU8y6LnH9hFdp+2ZVU=";
   };
 
   outputs = [
