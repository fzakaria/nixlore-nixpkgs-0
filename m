From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-10-27 -> 1.1-unstable-2026-11-04
Date: Wed, 11 Nov 2026 18:46:03 +0000
Message-ID: <586854.patch.d9eb1d3078d5@nixpkgs.nixlore.dev>
In-Reply-To: <586854@nixpkgs.nixlore.dev>
References: <586854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586854/commits/d9eb1d3078d576bcdb17947fcc7a0f92e3ed46f5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 5ee3c5f0ac25..31e6b1f593f1 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-10-27";
+  version = "1.1-unstable-2026-11-04";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "1e654443e4c0a54b40709c0208aa0eeba41e6142";
-    hash = "sha256-FfBad4S6b32eoSLid0n4PsTIbkQxI+97AyETF2HnPfo=";
+    rev = "497aa6cdd26f45f8064b78916b00a773eab4ded7";
+    hash = "sha256-YTyhKGursjmOSrP1rjtRT7V13+3T227mEZlygAoEq6Y=";
   };
 
   nativeBuildInputs = [
