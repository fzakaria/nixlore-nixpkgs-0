From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steelix: 0-unstable-2026-10-18 -> 0-unstable-2026-10-22
Date: Sun, 01 Nov 2026 14:59:32 +0000
Message-ID: <581793.patch.c4e2d5a55dd9@nixpkgs.nixlore.dev>
In-Reply-To: <581793@nixpkgs.nixlore.dev>
References: <581793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581793/commits/c4e2d5a55dd93139c2b034dcd24d28e809821a65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steelix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/steelix/package.nix b/pkgs/by-name/st/steelix/package.nix
index 6e6a1f17c7a2..0b1846cd82af 100644
--- a/pkgs/by-name/st/steelix/package.nix
+++ b/pkgs/by-name/st/steelix/package.nix
@@ -41,13 +41,13 @@ let
   steelix-unwrapped = helix-unwrapped.overrideAttrs (
     finalAttrs: _: {
       pname = "steelix-unwrapped";
-      version = "0-unstable-2026-10-18";
+      version = "0-unstable-2026-10-22";
 
       src = fetchFromGitHub {
         owner = "mattwparas";
         repo = "helix";
-        rev = "16a26934f39152b5cd81bf2f6944e18e680314d0";
-        hash = "sha256-FU4WIMHhIyvEMxHeN8+Qgb3VHsU6DP74ylsyZACLzM8=";
+        rev = "424add100eac9ca258d969b985a8ac370469ec05";
+        hash = "sha256-wBjRHntxoxT+fo85i0rct/NWN/OG/Z6nVky/Efb2gjE=";
       };
 
       cargoDeps = rustPlatform.fetchCargoVendor {
