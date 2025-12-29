From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaviate: 1.33.2 -> 1.33.11
Date: Mon, 29 Dec 2025 14:05:46 +0000
Message-ID: <475051.patch.0b8618fa0d1e@nixpkgs.nixlore.dev>
In-Reply-To: <475051@nixpkgs.nixlore.dev>
References: <475051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475051/commits/0b8618fa0d1ee29d4e93496b6a8fac4d6c37abf7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-67819 and CVE-2025-67818.
https://weaviate.io/blog/weaviate-security-release-november-2025

Changes:
https://github.com/weaviate/weaviate/releases/tag/v1.33.11
https://github.com/weaviate/weaviate/releases/tag/v1.33.10
https://github.com/weaviate/weaviate/releases/tag/v1.33.9
https://github.com/weaviate/weaviate/releases/tag/v1.33.8
https://github.com/weaviate/weaviate/releases/tag/v1.33.7
https://github.com/weaviate/weaviate/releases/tag/v1.33.6
https://github.com/weaviate/weaviate/releases/tag/v1.33.5
https://github.com/weaviate/weaviate/releases/tag/v1.33.4
https://github.com/weaviate/weaviate/releases/tag/v1.33.3
---
 pkgs/by-name/we/weaviate/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index 9a0c0d05aa66..09bda312f34d 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "weaviate";
-  version = "1.33.2";
+  version = "1.33.11";
 
   src = fetchFromGitHub {
     owner = "weaviate";
     repo = "weaviate";
     rev = "v${version}";
-    hash = "sha256-+QchAvIBJcbrwveeGHXFC+96oD5Uy/+lqMV/vxRPzbk=";
+    hash = "sha256-v7RnWb3Lg++AasNY2LzvMRfatDzPecrV47gScep6opY=";
   };
 
-  vendorHash = "sha256-KiDU9fw/4vIhI0XbEzUfw+HhopJniVeGhFVJBbLkixU=";
+  vendorHash = "sha256-JG8UwPGij3F2zCMVNgPiRyPegL0aIsWy4rchKmWaAro=";
 
   subPackages = [ "cmd/weaviate-server" ];
 
@@ -31,7 +31,7 @@ buildGoModule rec {
 
   meta = {
     description = "ML-first vector search engine";
-    homepage = "https://github.com/semi-technologies/weaviate";
+    homepage = "https://github.com/weaviate/weaviate";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ dit7ya ];
   };
