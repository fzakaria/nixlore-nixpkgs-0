From: "Tim Schumacher" <timschumi@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ghidra-extensions.ghidra-firmware-utils: 2024.04.20 -> 2025.12.14
Date: Tue, 09 Dec 2025 06:30:38 +0000
Message-ID: <469200.patch.082b11f3e3a1@nixpkgs.nixlore.dev>
In-Reply-To: <469200@nixpkgs.nixlore.dev>
References: <469200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469200/commits/082b11f3e3a1a3a0dc4f48cf1e5bfafdd4df7fb2
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ghidra/extensions/ghidra-firmware-utils/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix b/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
index c201816c4fc8..84d02853d5b7 100644
--- a/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/ghidra-firmware-utils/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "ghidra-firmware-utils";
-  version = "2024.04.20";
+  version = "2025.12.14";
 
   src = fetchFromGitHub {
     owner = "al3xtjames";
     repo = "ghidra-firmware-utils";
     rev = finalAttrs.version;
-    hash = "sha256-BbPRSD1EzgMA3TCKHyNqLjzEgiOm67mLJuOeFOTvd0I=";
+    hash = "sha256-dg3b2Ft7fFRGhWhZILEEKY3hAXk0Ha4dwDusgkPgZ34=";
   };
 
   meta = {
