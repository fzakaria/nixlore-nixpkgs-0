From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lis: 2.1.10 -> 2.1.11
Date: Wed, 03 Jun 2026 12:37:09 +0000
Message-ID: <527535.patch.230d97228d31@nixpkgs.nixlore.dev>
In-Reply-To: <527535@nixpkgs.nixlore.dev>
References: <527535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527535/commits/230d97228d3195ea3191719399f38e512d607b27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lis/package.nix b/pkgs/by-name/li/lis/package.nix
index bc02a046a6b7..3a664cc2398c 100644
--- a/pkgs/by-name/li/lis/package.nix
+++ b/pkgs/by-name/li/lis/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lis";
-  version = "2.1.10";
+  version = "2.1.11";
 
   src = fetchzip {
     url = "https://www.ssisc.org/lis/dl/lis-${finalAttrs.version}.zip";
-    hash = "sha256-rRtme4ItbvL8xGBSeoCD5f+INPPhmlON8cVt+q+puSc=";
+    hash = "sha256-RyNFHdezJyE8rJohxW3FmcqD+4N+7+ejD1z/DplQHe8=";
   };
 
   enableParallelBuilding = true;
