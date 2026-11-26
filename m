From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/43] musescore-evolution: 3.7.0-unstable-2026-10-27 -> 3.7.0-unstable-2026-11-20
Date: Thu, 26 Nov 2026 08:14:49 +0000
Message-ID: <593487.patch.239c47d20578@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/239c47d20578555efc3103219886a171e2b0f43c
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 43d6dbd7d3d4..3d2f2a5d0c5d 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-10-27";
+  version = "3.7.0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "97b26c87481ffa6f79a6f2f80dde350416d55208";
-    hash = "sha256-B/G9MsZ/0PNJ0iyYTa/8D1HvDo7D8YLxAksvhxK6AOM=";
+    rev = "d7bc379832dd084a2d496e3f23238263eb830464";
+    hash = "sha256-JotwwgGdawapnitoNDL+bMM2cpXyjOpoWs4CdPbRSHo=";
   };
 
   patches = [
