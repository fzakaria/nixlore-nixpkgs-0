From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mieru: 3.35.0 -> 3.36.0
Date: Tue, 25 Aug 2026 05:26:33 +0000
Message-ID: <556312.patch.cf2a87728c53@nixpkgs.nixlore.dev>
In-Reply-To: <556312@nixpkgs.nixlore.dev>
References: <556312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556312/commits/cf2a87728c53f47fbed1baf36ccc8138783289ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mieru/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mieru/package.nix b/pkgs/by-name/mi/mieru/package.nix
index e89c8b4f13b1..66eac9b7f88c 100644
--- a/pkgs/by-name/mi/mieru/package.nix
+++ b/pkgs/by-name/mi/mieru/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "mieru";
-  version = "3.35.0";
+  version = "3.36.0";
 
   src = fetchFromGitHub {
     owner = "enfein";
     repo = "mieru";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-qfVC/Cvp7oNppbtDCK2FHE51lHzLSAoAquwVLH+CSYA=";
+    hash = "sha256-P2M05E1kz+7WGGn0oG1q8GO6qMClBJiZNtRHyLy/DCc=";
   };
 
   vendorHash = "sha256-pKcdvP38fZ2KFYNDx6I4TfmnnvWKzFDvz80xMkUojqM=";
