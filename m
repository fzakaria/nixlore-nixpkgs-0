From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.14.0-unstable-2026-11-24 -> 0.14.0-unstable-2026-12-03
Date: Sun, 06 Dec 2026 15:07:59 +0000
Message-ID: <598339.patch.b7a00eb6adc4@nixpkgs.nixlore.dev>
In-Reply-To: <598339@nixpkgs.nixlore.dev>
References: <598339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598339/commits/b7a00eb6adc4f6077db75fe43fed2662b8204842
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klipper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klipper/package.nix b/pkgs/by-name/kl/klipper/package.nix
index 7f19c212bd5e..79fefd9c2489 100644
--- a/pkgs/by-name/kl/klipper/package.nix
+++ b/pkgs/by-name/kl/klipper/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.14.0-unstable-2026-11-24";
+  version = "0.14.0-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "Klipper3d";
     repo = "klipper";
-    rev = "7558e8c2f6f3f2ca4b5ff1ddd85d2b82f0c3881d";
-    sha256 = "sha256-zWy8lV7pwLd86F3/GRuP0zWVHkHTQvVfNBIMZegMHyI=";
+    rev = "f7e0207c4e82c1961476874aad070b1dfc76667e";
+    sha256 = "sha256-474thUMn6LjidFXnvFPASnFu1np3IjZP5gydkdNLHDk=";
   };
 
   sourceRoot = "${src.name}/klippy";
