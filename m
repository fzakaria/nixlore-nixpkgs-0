From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-05-17 -> 1.1-unstable-2026-05-27
Date: Fri, 29 May 2026 04:32:22 +0000
Message-ID: <525428.patch.86e5f726d2cd@nixpkgs.nixlore.dev>
In-Reply-To: <525428@nixpkgs.nixlore.dev>
References: <525428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525428/commits/86e5f726d2cdaf32f8dcb81c92389b971208b17e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index b4fe6adee98a..d5bef23c640a 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-05-17";
+  version = "1.1-unstable-2026-05-27";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "c851d65266db262918df279fa3d67a2170782fb4";
-    hash = "sha256-EW9NrPw5jM7Zyyg0YI5E3Ln/NUw/KU2Rc/culAU2CQ8=";
+    rev = "c69c1ceb1176a03782f13bb8ae54883a44cb2d5d";
+    hash = "sha256-d/9tlGAo66v0C2/erdoDyLXqoxqaTExztlxbFE4V7d8=";
   };
 
   nativeBuildInputs = [
