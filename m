From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] katawa-shoujo-re-engineered: 2.0.5 -> 2.0.5-unstable-2026-11-28
Date: Sun, 29 Nov 2026 01:04:05 +0000
Message-ID: <594823.patch.81f405f727a5@nixpkgs.nixlore.dev>
In-Reply-To: <594823@nixpkgs.nixlore.dev>
References: <594823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594823/commits/81f405f727a58aa7960fcecd2d15ced917e77573
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
index 0b021c7e8f1c..141bc2ce3c81 100644
--- a/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo-re-engineered/package.nix
@@ -10,14 +10,15 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "katawa-shoujo-re-engineered";
-  version = "2.0.5";
+  # Use unstable to fix https://codeberg.org/fhs/katawa-shoujo-re-engineered/issues/238
+  version = "2.0.5-unstable-2026-11-28";
 
   src = fetchFromCodeberg {
     # GitHub mirror at fleetingheart/ksre
     owner = "fhs";
     repo = "katawa-shoujo-re-engineered";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-x04Hv9m50q/QCSPnMP/HHxtjvmQeS3G00kUVeqtdV2k=";
+    rev = "dc09f031ec210f69a7f88c7d1a8544fc30d02f32";
+    hash = "sha256-nxQltMiuf/+M90MdTePt3mabVAXmPvodsAf7N4wmyzc=";
   };
 
   desktopItems = [
