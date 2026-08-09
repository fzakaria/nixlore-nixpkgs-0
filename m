From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.732 -> 0.734
Date: Sun, 09 Aug 2026 15:01:40 +0000
Message-ID: <550815.patch.1e5c6e88f795@nixpkgs.nixlore.dev>
In-Reply-To: <550815@nixpkgs.nixlore.dev>
References: <550815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550815/commits/1e5c6e88f795b7ed5ad9d7bc9ad3503cc8167276
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 4584f7683907..64b877aeac0f 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
-  version = "0.732";
+  version = "0.734";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     tag = finalAttrs.version;
-    hash = "sha256-EyRYmH6iABKsjezOCBudv4z20zW0YRD7GpdkLcfJQoI=";
+    hash = "sha256-s3UdKdMVc7PNKZpD+ZutC/+ux3UsGW7HSDjhbagTJgM=";
   };
 
   nativeBuildInputs = [ cmake ];
