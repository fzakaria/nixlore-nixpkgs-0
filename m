From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spi-tools: 1.1.0 -> 1.2.0
Date: Sun, 01 Nov 2026 03:03:20 +0000
Message-ID: <581628.patch.d4262976dc9c@nixpkgs.nixlore.dev>
In-Reply-To: <581628@nixpkgs.nixlore.dev>
References: <581628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581628/commits/d4262976dc9ca790c00cb9992ad389f65f3b3aec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spi-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sp/spi-tools/package.nix b/pkgs/by-name/sp/spi-tools/package.nix
index 5c5ac3f55536..021d106fe06b 100644
--- a/pkgs/by-name/sp/spi-tools/package.nix
+++ b/pkgs/by-name/sp/spi-tools/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "spi-tools";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "cpb-";
     repo = "spi-tools";
     tag = finalAttrs.version;
-    hash = "sha256-mlOpgzJ8YFX+2y8+V3A2WjsnOzzj+fF8lJHqzoEP30s=";
+    hash = "sha256-fhY5uXH3u/mVK1fp/dukzwr3Msp/Prv7CD9SZBw+qrw=";
   };
 
   nativeBuildInputs = [
