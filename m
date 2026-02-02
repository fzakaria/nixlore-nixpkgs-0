From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weaviate: 1.33.2 -> 1.33.11
Date: Mon, 02 Feb 2026 09:29:56 +0000
Message-ID: <486211.patch.6274587192c0@nixpkgs.nixlore.dev>
In-Reply-To: <486211@nixpkgs.nixlore.dev>
References: <486211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486211/commits/6274587192c053b0af6034d823d37043dd385cbb
X-GitHub-Login: wegank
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
 pkgs/by-name/we/weaviate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index c8dc592e3017..09bda312f34d 100644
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
 
