From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dness: 0.5.7 -> 0.6.0
Date: Tue, 24 Mar 2026 16:08:24 +0000
Message-ID: <503088.patch.6512cb9c1669@nixpkgs.nixlore.dev>
In-Reply-To: <503088@nixpkgs.nixlore.dev>
References: <503088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503088/commits/6512cb9c16692d24656b0510062969150fbd848d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dness/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dness/package.nix b/pkgs/by-name/dn/dness/package.nix
index ef3becefebd6..b253b51d56c7 100644
--- a/pkgs/by-name/dn/dness/package.nix
+++ b/pkgs/by-name/dn/dness/package.nix
@@ -9,16 +9,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "dness";
-  version = "0.5.7";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "nickbabcock";
     repo = "dness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vty4ec6aoUh3p2b9vLkNeS5R4pJWzjwYrC5DtVVyhT8=";
+    hash = "sha256-Znlygpq0EetCLjtZC39ksaVFeuwMmqI5FhHxsliw+oE=";
   };
 
-  cargoHash = "sha256-WhSeNukPjgM7Cy8LWi/s1YGa5/UxsFU1NGL7vIUlU58=";
+  cargoHash = "sha256-2NT67tVMI511iISDln3p66Ls8XSLze0JSQZ50/s24tM=";
 
   doCheck = false; # Many tests require network access
 
