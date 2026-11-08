From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gbsplay: 0.0.103 -> 0.0.104
Date: Sun, 08 Nov 2026 01:38:35 +0000
Message-ID: <584786.patch.ae536c776c86@nixpkgs.nixlore.dev>
In-Reply-To: <584786@nixpkgs.nixlore.dev>
References: <584786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584786/commits/ae536c776c86f77f513db08f9735ddfd6c1ecf98
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gb/gbsplay/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gb/gbsplay/package.nix b/pkgs/by-name/gb/gbsplay/package.nix
index ca8725e56559..ec149965cf76 100644
--- a/pkgs/by-name/gb/gbsplay/package.nix
+++ b/pkgs/by-name/gb/gbsplay/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gbsplay";
-  version = "0.0.103";
+  version = "0.0.104";
 
   src = fetchFromGitHub {
     owner = "mmitch";
     repo = "gbsplay";
     tag = finalAttrs.version;
-    hash = "sha256-6SmwGuTnzn97ZNlTkkx4BfhFqurAS8Ugr1sk5khmhJM=";
+    hash = "sha256-36aCxgZ4S0lYI3/Cd/qkXj5PVLRnKYw4cb8FE2mhI+0=";
   };
 
   configureFlags = [
