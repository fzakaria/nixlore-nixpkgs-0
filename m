From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: 1.14.1 -> 1.14.2
Date: Wed, 07 Oct 2026 09:43:49 +0000
Message-ID: <571236.patch.2d010b6db1b7@nixpkgs.nixlore.dev>
In-Reply-To: <571236@nixpkgs.nixlore.dev>
References: <571236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571236/commits/2d010b6db1b7356fc59a77cf4124fc0c6172031b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/niks3/compare/v1.14.1...v1.14.2

Changelog: https://github.com/Mic92/niks3/releases/tag/v1.14.2
---
 pkgs/by-name/ni/niks3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index 6447d88ea5b3..66395bca6417 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
-  version = "1.14.1";
+  version = "1.14.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "niks3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v7g+LinnPIhxq+/wazF5KcIvpSgMWTiNweLIWnSXJcI=";
+    hash = "sha256-R3epbW1azDyac2Z5aNFOftgI9Y/qDLliO42eKgB54W0=";
   };
 
   vendorHash = "sha256-9vV4LoOGg0OToRRvMjEnEqxYwiMZobofcxOMIgQJXug=";
