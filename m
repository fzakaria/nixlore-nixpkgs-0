From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exoscale-cli: 1.102.1 -> 1.104.1
Date: Sat, 14 Nov 2026 16:37:47 +0000
Message-ID: <588263.patch.d7e803f11eae@nixpkgs.nixlore.dev>
In-Reply-To: <588263@nixpkgs.nixlore.dev>
References: <588263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588263/commits/d7e803f11eae48b0f7572dfdb049b7707f285a0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exoscale-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exoscale-cli/package.nix b/pkgs/by-name/ex/exoscale-cli/package.nix
index b3e6259c9b9a..8b68bc8c26b2 100644
--- a/pkgs/by-name/ex/exoscale-cli/package.nix
+++ b/pkgs/by-name/ex/exoscale-cli/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "exoscale-cli";
-  version = "1.102.1";
+  version = "1.104.1";
 
   src = fetchFromGitHub {
     owner = "exoscale";
     repo = "cli";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-j+UTgvXcaLBiZP2LRu41eaFLCHUVaowqlWjBcbxDW6w=";
+    sha256 = "sha256-Xp1GZYAyez6PkpX2lVXmUktGpw9IOEkUF6m1lQLcC7c=";
   };
 
   vendorHash = null;
