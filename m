From: "Korny666" <12656521+Korny666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mixing-station: 3.1.3 -> 3.2.0
Date: Thu, 29 Oct 2026 20:16:43 +0000
Message-ID: <580662.patch.45ad598f0a94@nixpkgs.nixlore.dev>
In-Reply-To: <580662@nixpkgs.nixlore.dev>
References: <580662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580662/commits/45ad598f0a9481b176d8cef1785593a6905b6393
X-GitHub-Login: Korny666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mixing-station/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index a5e275440858..2faf2c752731 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,13 +22,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.1.3";
+  version = "3.2.0";
 
   src = fetchzip {
     url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
     name = "mixing-station-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-5fdN3gv16KFZeBcSA15cnYZP9JhVSvyedkPJ03dqLg0=";
+    hash = "sha256-gm71xN9UnyGmkR7/fCMEh+vf4IMDqduyBysihVpQfu8=";
     stripRoot = false;
   };
 
