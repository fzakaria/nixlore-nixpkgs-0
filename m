From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gh-classroom: 0.1.14 -> 0.1.15
Date: Fri, 29 Aug 2025 18:28:48 +0000
Message-ID: <438344.patch.d753792abf7f@nixpkgs.nixlore.dev>
In-Reply-To: <438344@nixpkgs.nixlore.dev>
References: <438344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438344/commits/d753792abf7f6efb889bf00f841bbd7c21f5219e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/gh-classroom/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gh/gh-classroom/package.nix b/pkgs/by-name/gh/gh-classroom/package.nix
index 910e31d7f12f..d107c02b330b 100644
--- a/pkgs/by-name/gh/gh-classroom/package.nix
+++ b/pkgs/by-name/gh/gh-classroom/package.nix
@@ -9,16 +9,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "gh-classroom";
-  version = "0.1.14";
+  version = "0.1.15";
 
   src = fetchFromGitHub {
     owner = "github";
     repo = "gh-classroom";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h9j8B/MGZ4JJOJRj41IIQ9trQJZ4oqvT6ee9lc0P4oo=";
+    hash = "sha256-s7S7rk5I0mdXZh4pz1aF0btntuse3mpSZe/JiS/KlkU=";
   };
 
-  vendorHash = "sha256-UFV3KiRnefrdOwRsHQeo8mx8Z+sI1Rk5yu3jdZxUHxo=";
+  vendorHash = "sha256-7P1TTv6EW351EbLT+oruztE5Zs9I01uRnel+OGUdV6M=";
 
   ldflags = [
     "-s"
