From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] verilator: 5.038 -> 5.040
Date: Wed, 10 Sep 2025 02:55:30 +0000
Message-ID: <441650.patch.0aaea8f2d479@nixpkgs.nixlore.dev>
In-Reply-To: <441650@nixpkgs.nixlore.dev>
References: <441650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441650/commits/0aaea8f2d479c7c8b2eca9e28844059332593be5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verilator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/verilator/package.nix b/pkgs/by-name/ve/verilator/package.nix
index bb5cf627c148..d0f82ec46105 100644
--- a/pkgs/by-name/ve/verilator/package.nix
+++ b/pkgs/by-name/ve/verilator/package.nix
@@ -19,7 +19,7 @@
 
 stdenv.mkDerivation rec {
   pname = "verilator";
-  version = "5.038";
+  version = "5.040";
 
   # Verilator gets the version from this environment variable
   # if it can't do git describe while building.
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     owner = "verilator";
     repo = "verilator";
     rev = "v${version}";
-    hash = "sha256-uPGVE7y3zm+5ZydGjd1+/kIjW+a5u6d+YzjUSE4KnCY=";
+    hash = "sha256-S+cDnKOTPjLw+sNmWL3+Ay6+UM8poMadkyPSGd3hgnc=";
   };
 
   enableParallelBuilding = true;
