From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] melonds: 1.1-unstable-2026-08-24 -> 1.1-unstable-2026-10-27
Date: Sat, 31 Oct 2026 03:59:48 +0000
Message-ID: <581255.patch.e1997fb32e3a@nixpkgs.nixlore.dev>
In-Reply-To: <581255@nixpkgs.nixlore.dev>
References: <581255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581255/commits/e1997fb32e3ab776f7e7ee4c6be2ad9524d61a21
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/melonds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/melonds/package.nix b/pkgs/by-name/me/melonds/package.nix
index 279301bd0720..f0157313edd8 100644
--- a/pkgs/by-name/me/melonds/package.nix
+++ b/pkgs/by-name/me/melonds/package.nix
@@ -28,13 +28,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "melonds";
-  version = "1.1-unstable-2026-08-24";
+  version = "1.1-unstable-2026-10-27";
 
   src = fetchFromGitHub {
     owner = "melonDS-emu";
     repo = "melonDS";
-    rev = "906e9ebb27da8c6a715cd7abab4abfe8a8d29427";
-    hash = "sha256-hJFzH7qPk2NIXl9OQQyqSId6uofJ//FoslmbyX5ZjUk=";
+    rev = "1e654443e4c0a54b40709c0208aa0eeba41e6142";
+    hash = "sha256-FfBad4S6b32eoSLid0n4PsTIbkQxI+97AyETF2HnPfo=";
   };
 
   nativeBuildInputs = [
