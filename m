From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gelasio: unstable-2022-06-09 -> unstable-2025-06-30
Date: Wed, 10 Sep 2025 22:04:45 +0000
Message-ID: <441907.patch.35ae775d6b6b@nixpkgs.nixlore.dev>
In-Reply-To: <441907@nixpkgs.nixlore.dev>
References: <441907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441907/commits/35ae775d6b6b58f883f3aa584885d11b375ee652
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gelasio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gelasio/package.nix b/pkgs/by-name/ge/gelasio/package.nix
index 1a0ef4b5bcd0..bc3a91058b61 100644
--- a/pkgs/by-name/ge/gelasio/package.nix
+++ b/pkgs/by-name/ge/gelasio/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "gelasio";
-  version = "0-unstable-2022-06-09";
+  version = "0-unstable-2025-06-30";
 
   src = fetchFromGitHub {
     owner = "SorkinType";
     repo = "Gelasio";
-    rev = "a75c6d30a35f74cdbaea1813bdbcdb64bb11d3d5";
-    hash = "sha256-ncm0lSDPPPREdxTx3dGl6OGBn4FGAjFTlQpA6oDCdMI=";
+    rev = "4d7a1d2c662582095982a3851e50d7f1e034255b";
+    hash = "sha256-GfJjpiTBayNfGULf3vqFOvQw9rqXIe8JJmF3fI9Km+Y=";
   };
 
   dontBuild = true;
