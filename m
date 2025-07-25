From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dynarmic: 6.7.0-unstable-2025-03-16 -> 0-unstable-2025-09-06
Date: Fri, 25 Jul 2025 12:56:42 +0000
Message-ID: <428316.patch.22cf2c870dd6@nixpkgs.nixlore.dev>
In-Reply-To: <428316@nixpkgs.nixlore.dev>
References: <428316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428316/commits/22cf2c870dd6f8ee0cd49ccf135519ca1a118442
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dy/dynarmic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dy/dynarmic/package.nix b/pkgs/by-name/dy/dynarmic/package.nix
index 446cd544b346..29f9c8bfd08b 100644
--- a/pkgs/by-name/dy/dynarmic/package.nix
+++ b/pkgs/by-name/dy/dynarmic/package.nix
@@ -64,13 +64,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dynarmic";
-  version = "6.7.0-unstable-2025-03-16";
+  version = "0-unstable-2025-09-06";
 
   src = fetchFromGitHub {
     owner = "azahar-emu";
     repo = "dynarmic";
-    rev = "278405bd71999ed3f3c77c5f78344a06fef798b9";
-    hash = "sha256-D7nXn5y0h8FV0V8Tc8uBlRoeEU+gcpt44afujZvG+1A=";
+    rev = "cbca2f5761a838e99ee6a9ffde206f9e076569d0";
+    hash = "sha256-IvA/UP9+3W8meih5cr5a4cLZLa0i6P3xnYDa+bM+2hw=";
   };
 
   patches = [
