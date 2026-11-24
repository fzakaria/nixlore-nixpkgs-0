From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-11-04 -> 1.1-unstable-2026-11-22
Date: Tue, 24 Nov 2026 04:17:31 +0000
Message-ID: <592420.patch.d39b68484ffe@nixpkgs.nixlore.dev>
In-Reply-To: <592420@nixpkgs.nixlore.dev>
References: <592420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592420/commits/d39b68484ffe5de8788158dacac297241f35c6d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 31e6b1f593f1..f118e8bc3a3c 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-11-04";
+  version = "1.1-unstable-2026-11-22";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "497aa6cdd26f45f8064b78916b00a773eab4ded7";
-    hash = "sha256-YTyhKGursjmOSrP1rjtRT7V13+3T227mEZlygAoEq6Y=";
+    rev = "ff972523f8a70e877dd054439876c3c8c6b79197";
+    hash = "sha256-H71BbYQl2IMI8/Us11Gi8FvBSkI9E9QBBCgGk/1KP7I=";
   };
 
   nativeBuildInputs = [
