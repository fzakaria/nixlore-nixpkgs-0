From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: 0.13.0-unstable-2026-09-28 -> 0.13.0-unstable-2026-10-01
Date: Sat, 10 Oct 2026 08:48:44 +0000
Message-ID: <572422.patch.7b894ec8b5bd@nixpkgs.nixlore.dev>
In-Reply-To: <572422@nixpkgs.nixlore.dev>
References: <572422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572422/commits/7b894ec8b5bdf252a4bf4a458a6f6a6d6d1cfa9d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klipper/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/kl/klipper/package.nix b/pkgs/by-name/kl/klipper/package.nix
index 4d1d1359483b..8c24268738cd 100644
--- a/pkgs/by-name/kl/klipper/package.nix
+++ b/pkgs/by-name/kl/klipper/package.nix
@@ -14,13 +14,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "klipper";
-  version = "0.13.0-unstable-2026-09-28";
+  version = "0.13.0-unstable-2026-10-01";
 
   src = fetchFromGitHub {
     owner = "Klipper3d";
     repo = "klipper";
-    rev = "7bc4d09465d31cd30fc0822e8d0abe02cc8c547f";
-    sha256 = "sha256-DcRYuS2pxM3clbmk93GZhWAFjwoDVF7ZqNBTq2fm8x0=";
+    rev = "e2b99a9159f992169c1ba53029dec020e850cc99";
+    sha256 = "sha256-kB7RYtPkukZ2ZKBCRZBRf6bM6muP0u+qN2Q29qNno5k=";
   };
 
   sourceRoot = "${src.name}/klippy";
