From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-11-22 -> 1.1-unstable-2026-12-03
Date: Thu, 03 Dec 2026 23:13:39 +0000
Message-ID: <597253.patch.d578d8a1990d@nixpkgs.nixlore.dev>
In-Reply-To: <597253@nixpkgs.nixlore.dev>
References: <597253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597253/commits/d578d8a1990de22446912cc3ebb28bc24a93c178
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index f118e8bc3a3c..617f67d84f45 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-11-22";
+  version = "1.1-unstable-2026-12-03";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "ff972523f8a70e877dd054439876c3c8c6b79197";
-    hash = "sha256-H71BbYQl2IMI8/Us11Gi8FvBSkI9E9QBBCgGk/1KP7I=";
+    rev = "8818c4fe2c48790c94bf84d49e91bbd82efe5ebc";
+    hash = "sha256-XOxZJ1KpT0+2JH02MNA2VQkAOah6a+CBKad6G/Fbfik=";
   };
 
   nativeBuildInputs = [
