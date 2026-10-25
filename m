From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uefitool: A75 -> A76
Date: Sun, 25 Oct 2026 07:23:10 +0000
Message-ID: <578650.patch.dbc31b37a928@nixpkgs.nixlore.dev>
In-Reply-To: <578650@nixpkgs.nixlore.dev>
References: <578650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578650/commits/dbc31b37a9281c17b4d9d51bf8acf1bbee31f834
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/uefitool/new-engine.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/system/uefitool/new-engine.nix b/pkgs/tools/system/uefitool/new-engine.nix
index 0ade322e471f..b40c8e99b561 100644
--- a/pkgs/tools/system/uefitool/new-engine.nix
+++ b/pkgs/tools/system/uefitool/new-engine.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uefitool";
-  version = "A75";
+  version = "A76";
 
   src = fetchFromGitHub {
     owner = "LongSoft";
     repo = "uefitool";
     tag = finalAttrs.version;
-    hash = "sha256-nBlU5zrDiMig5T+XvhlrV73ILHRkU1/aOeG0NgELxoU=";
+    hash = "sha256-EW2beeuwhMAplI9eBsa+MGTUJTybocxuDaTLrfb8SCU=";
   };
 
   buildInputs = [ qt6.qtbase ];
