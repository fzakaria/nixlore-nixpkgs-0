From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] musescore-evolution: 3.7.0-unstable-2026-09-13 -> 3.7.0-unstable-2026-09-22
Date: Thu, 24 Sep 2026 07:18:31 +0000
Message-ID: <566407.patch.6b68daccfaf5@nixpkgs.nixlore.dev>
In-Reply-To: <566407@nixpkgs.nixlore.dev>
References: <566407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566407/commits/6b68daccfaf511893379c66feb2025af52573a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/musescore-evolution/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
index 8d1db5fbb736..22778b6ba0f1 100644
--- a/pkgs/by-name/mu/musescore-evolution/package.nix
+++ b/pkgs/by-name/mu/musescore-evolution/package.nix
@@ -28,13 +28,13 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "musescore-evolution";
-  version = "3.7.0-unstable-2026-09-13";
+  version = "3.7.0-unstable-2026-09-22";
 
   src = fetchFromGitHub {
     owner = "Jojo-Schmitz";
     repo = "MuseScore";
-    rev = "2cdb852980595176f95442c06cb7960afae40e1b";
-    hash = "sha256-Ghmcd2dEc2H2lNwEiSwax1LDTHVMn0MbUiud564O0ds=";
+    rev = "29e066cd0955aed437239f17cbb6e46317dc73ee";
+    hash = "sha256-gf5AK3JK2SPRU7rse7ld3jX5T+yhUqXVg8/ZS03iFkM=";
   };
 
   patches = [
