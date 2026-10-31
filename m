From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] homepage-dashboard: 2.6.0 -> 2.7.0
Date: Sat, 31 Oct 2026 03:41:21 +0000
Message-ID: <581251.patch.8c1b492e556f@nixpkgs.nixlore.dev>
In-Reply-To: <581251@nixpkgs.nixlore.dev>
References: <581251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581251/commits/8c1b492e556f134433daa4952f73f01c6c741a59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ho/homepage-dashboard/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ho/homepage-dashboard/package.nix b/pkgs/by-name/ho/homepage-dashboard/package.nix
index 9fec8704b2b0..782f506521e3 100644
--- a/pkgs/by-name/ho/homepage-dashboard/package.nix
+++ b/pkgs/by-name/ho/homepage-dashboard/package.nix
@@ -31,13 +31,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "homepage-dashboard";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "gethomepage";
     repo = "homepage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9KzQnayvl0uSHHTiapWBnwSFDYyFgnq91QQaMJsPcrE=";
+    hash = "sha256-XxUVUd2HOcY/B6s2G7N03f+z2cO9+h6K9S03L1ul1AU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-zkayZVz+5fO4Wb3hzvMcqJVMEeFWUi9PsBycYI+gXpM=";
+    hash = "sha256-CGO+YcqFVyS6W7706T7sPC81eG2GnMb+M44o6FRrPUo=";
   };
 
   nativeBuildInputs = [
