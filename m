From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpr: 1.12.0 -> 1.14.0
Date: Sat, 29 Nov 2025 09:50:54 +0000
Message-ID: <466204.patch.d26b1db40d16@nixpkgs.nixlore.dev>
In-Reply-To: <466204@nixpkgs.nixlore.dev>
References: <466204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466204/commits/d26b1db40d160ba42eada9665fa8a502ab289a78
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libcpr/package.nix b/pkgs/by-name/li/libcpr/package.nix
index d3f10664c66f..2816dd1ed4a0 100644
--- a/pkgs/by-name/li/libcpr/package.nix
+++ b/pkgs/by-name/li/libcpr/package.nix
@@ -8,7 +8,7 @@
 }:
 
 let
-  version = "1.12.0";
+  version = "1.14.0";
 in
 stdenv.mkDerivation {
   pname = "libcpr";
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     owner = "libcpr";
     repo = "cpr";
     rev = version;
-    hash = "sha256-OkOyh2ibt/jX/Dc+TB1uSlWtzEhdSQwHVN96oCOh2yM=";
+    hash = "sha256-OGfCWrNkxs3yklG4xsr+n1S1nXcXCxL6AddeeFd8g6U=";
   };
 
   nativeBuildInputs = [ cmake ];
