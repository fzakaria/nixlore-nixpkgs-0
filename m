From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lepton-jpeg-util: 0.5.3 -> 0.5.8
Date: Mon, 23 Mar 2026 07:17:29 +0000
Message-ID: <502451.patch.64ccc8a7dad1@nixpkgs.nixlore.dev>
In-Reply-To: <502451@nixpkgs.nixlore.dev>
References: <502451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502451/commits/64ccc8a7dad149b8dc363b2e028afe5e83c8e047
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lepton-jpeg-util/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lepton-jpeg-util/package.nix b/pkgs/by-name/le/lepton-jpeg-util/package.nix
index 212aeff6362d..6d0006bf695a 100644
--- a/pkgs/by-name/le/lepton-jpeg-util/package.nix
+++ b/pkgs/by-name/le/lepton-jpeg-util/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lepton-jpeg-util";
-  version = "0.5.3";
+  version = "0.5.8";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "lepton_jpeg_rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DfVgQGGnrOOa/UdkYHSENbtxkbR0cTe08uglUM2hfGI=";
+    hash = "sha256-G46++ZRHdfaSElt9LwI1keDXXE2/VKH2m9+EY+QNOK4=";
   };
 
-  cargoHash = "sha256-AryHUFB6EWSUvKs+lBI16+A27VfRsr6aUtrwsiZxT28=";
+  cargoHash = "sha256-jO+LHoZKn0RORKRw5GIwO8kBoQMjvBrofRYN33OHm/I=";
 
   buildAndTestSubdir = "util";
 
