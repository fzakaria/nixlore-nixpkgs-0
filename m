From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sampo: 0.24.1 -> 0.26.0
Date: Mon, 07 Dec 2026 15:22:39 +0000
Message-ID: <598800.patch.ab2f70783e84@nixpkgs.nixlore.dev>
In-Reply-To: <598800@nixpkgs.nixlore.dev>
References: <598800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598800/commits/ab2f70783e849f3d3860604325eec87833a64438
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sampo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sampo/package.nix b/pkgs/by-name/sa/sampo/package.nix
index 01446d0e4943..334569f340f3 100644
--- a/pkgs/by-name/sa/sampo/package.nix
+++ b/pkgs/by-name/sa/sampo/package.nix
@@ -10,17 +10,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sampo";
-  version = "0.24.1";
+  version = "0.26.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bruits";
     repo = "sampo";
     tag = "cargo-sampo-v${finalAttrs.version}";
-    hash = "sha256-NSWM1LUghTavZd58G4hiJTQaZ3dpz1RqFm12Cc8WjY0=";
+    hash = "sha256-/oPnR7IQ8+WhnZarK9ljIYkLAPoT986saU1s9k69DnI=";
   };
 
-  cargoHash = "sha256-Rmi9Opfgm5tX1HpKD+YyWaHpsShLEODyE+zOH5UyxTo=";
+  cargoHash = "sha256-IwgeMhAUl7eHgUQv6zXcotXOrnr0cLtAiC/WUvMSv0Y=";
 
   nativeBuildInputs = [ pkg-config ];
 
