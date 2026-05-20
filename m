From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-05-11 -> 1.1-unstable-2026-05-17
Date: Wed, 20 May 2026 14:54:10 +0000
Message-ID: <522261.patch.88a0bf14d1ee@nixpkgs.nixlore.dev>
In-Reply-To: <522261@nixpkgs.nixlore.dev>
References: <522261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522261/commits/88a0bf14d1ee30feb5d8fc3cfa9cca93a55d0d5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index fb2b1df4da1d..b4fe6adee98a 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-05-11";
+  version = "1.1-unstable-2026-05-17";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "889e26e9490c828b039387e8a2ef04079b86801d";
-    hash = "sha256-mMeBDsZcljG4FAhkpYlQwfUjA0HMZKNlIx6ndkhn4C0=";
+    rev = "c851d65266db262918df279fa3d67a2170782fb4";
+    hash = "sha256-EW9NrPw5jM7Zyyg0YI5E3Ln/NUw/KU2Rc/culAU2CQ8=";
   };
 
   nativeBuildInputs = [
