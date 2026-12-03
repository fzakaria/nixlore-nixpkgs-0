From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gridcraft: 0.19.1 -> 0.20.0
Date: Thu, 03 Dec 2026 17:57:09 +0000
Message-ID: <597145.patch.ba08eaff84c4@nixpkgs.nixlore.dev>
In-Reply-To: <597145@nixpkgs.nixlore.dev>
References: <597145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597145/commits/ba08eaff84c4c61635b2f9936fc0bf1985995aed
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/gridcraft/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gr/gridcraft/package.nix b/pkgs/by-name/gr/gridcraft/package.nix
index 901a7c6b82db..664acdcfa7c9 100644
--- a/pkgs/by-name/gr/gridcraft/package.nix
+++ b/pkgs/by-name/gr/gridcraft/package.nix
@@ -35,7 +35,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gridcraft";
-  version = "0.19.1";
+  version = "0.20.0";
 
   __structuredAttrs = true;
 
@@ -43,10 +43,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "storytold";
     repo = "gridcraft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/dkhjj+BcL/+b/psYpRdO/vEG0zpiAt5fpIqkG7WLMw=";
+    hash = "sha256-rNTqRih+U5uqQX71btA+6i3mD0lDBv5WS8zBfq7VYXw=";
   };
 
-  cargoHash = "sha256-vkNDu60fJy9GOqQSqZItees+XOmta1qB5x5ibm8nBuM=";
+  cargoHash = "sha256-MY7wXgsN56KZfD17jvzUGlhUirce83R1KZp/VmsyOoo=";
 
   env = {
     CRAFT_FONTS_DIR = craft-fonts;
