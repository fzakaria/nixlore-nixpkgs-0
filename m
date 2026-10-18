From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godot: enable harfbuzz vector support for 4.7+
Date: Sun, 18 Oct 2026 14:09:14 +0000
Message-ID: <575619.patch.32e5861a5eab@nixpkgs.nixlore.dev>
In-Reply-To: <575619@nixpkgs.nixlore.dev>
References: <575619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575619/commits/32e5861a5eabf5d71f741dd3ea5348a9020413e1
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 30416a828ad9..21203d65725a 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -101,6 +101,7 @@ let
 
   harfbuzz-raster = harfbuzz.override {
     withRaster = lib.versionAtLeast version "4.7";
+    withVector = lib.versionAtLeast version "4.7";
     withCairo = lib.versionAtLeast version "4.7";
   };
 
