From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] principia: 2026.07.09 -> 2026.07.15
Date: Sat, 18 Jul 2026 16:21:05 +0000
Message-ID: <543266.patch.3bf09c94e654@nixpkgs.nixlore.dev>
In-Reply-To: <543266@nixpkgs.nixlore.dev>
References: <543266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543266/commits/3bf09c94e654b1ce1dd8f028f348dda93d80e2c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/principia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/principia/package.nix b/pkgs/by-name/pr/principia/package.nix
index faaae3be19ec..4c956d9f11d4 100644
--- a/pkgs/by-name/pr/principia/package.nix
+++ b/pkgs/by-name/pr/principia/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "principia";
-  version = "2026.07.09";
+  version = "2026.07.15";
 
   src = fetchFromGitHub {
     owner = "Bithack";
     repo = "principia";
     tag = finalAttrs.version;
-    hash = "sha256-DlAhlbJjVCWpcwa6WDRU3Vms3AgDZdjZjBuBy9MOPh4=";
+    hash = "sha256-kIUi5vXXI3R2P4ZsbfLdfmRexfpk0zWZAMhUjreZPuA=";
   };
 
   nativeBuildInputs = [
