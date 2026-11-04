From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sampo: 0.23.0 -> 0.24.0
Date: Wed, 04 Nov 2026 03:29:24 +0000
Message-ID: <582973.patch.bc50665fcad2@nixpkgs.nixlore.dev>
In-Reply-To: <582973@nixpkgs.nixlore.dev>
References: <582973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582973/commits/bc50665fcad22ba25e03bc3f3f23e836b1f0251e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sampo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sampo/package.nix b/pkgs/by-name/sa/sampo/package.nix
index fa71ba730984..2ad228b1d1d3 100644
--- a/pkgs/by-name/sa/sampo/package.nix
+++ b/pkgs/by-name/sa/sampo/package.nix
@@ -9,17 +9,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sampo";
-  version = "0.23.0";
+  version = "0.24.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bruits";
     repo = "sampo";
     tag = "cargo-sampo-v${finalAttrs.version}";
-    hash = "sha256-LcmLEauBHwCAXGV7x8zfWe9FKNjjcsTXiMnIL9xqVHk=";
+    hash = "sha256-Fg5/TDZsVFKabiASWm9Q70Ea8iVFNpniw2Ey82E3RtM=";
   };
 
-  cargoHash = "sha256-VWCv4XCUlWwtRW2xpl+1fugFQ3AunkwJE2jBqmm9y7c=";
+  cargoHash = "sha256-mWF4myPRJlzhqgw/NXLx6zFTGckufUOSN/jb6D3frFI=";
 
   nativeBuildInputs = [ pkg-config ];
 
