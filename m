From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lepton-jpeg-util: 0.5.8 -> 0.5.9
Date: Sat, 05 Dec 2026 02:06:37 +0000
Message-ID: <597762.patch.48f8845f54b6@nixpkgs.nixlore.dev>
In-Reply-To: <597762@nixpkgs.nixlore.dev>
References: <597762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597762/commits/48f8845f54b67cbd250e5e0d7f00884de63c22dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lepton-jpeg-util/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lepton-jpeg-util/package.nix b/pkgs/by-name/le/lepton-jpeg-util/package.nix
index 6d0006bf695a..e4e0a2fa227a 100644
--- a/pkgs/by-name/le/lepton-jpeg-util/package.nix
+++ b/pkgs/by-name/le/lepton-jpeg-util/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lepton-jpeg-util";
-  version = "0.5.8";
+  version = "0.5.9";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "lepton_jpeg_rust";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G46++ZRHdfaSElt9LwI1keDXXE2/VKH2m9+EY+QNOK4=";
+    hash = "sha256-tRRDpERFTDshQtTIvh4t9qo9QuncPVq8UIsXYDX65ng=";
   };
 
-  cargoHash = "sha256-jO+LHoZKn0RORKRw5GIwO8kBoQMjvBrofRYN33OHm/I=";
+  cargoHash = "sha256-GjwRn/OGld5dppuUMy5vysyKbNuXgKfQMnVprX8sYvU=";
 
   buildAndTestSubdir = "util";
 
