From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rahasher: 1.8.3 -> 1.8.4
Date: Sun, 11 Oct 2026 19:27:31 +0000
Message-ID: <572928.patch.2a1aef38806b@nixpkgs.nixlore.dev>
In-Reply-To: <572928@nixpkgs.nixlore.dev>
References: <572928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572928/commits/2a1aef38806b5a139f29d909dbd958b4c3ecf972
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rahasher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rahasher/package.nix b/pkgs/by-name/ra/rahasher/package.nix
index e3c0bffa13b2..18cb0d464e9b 100644
--- a/pkgs/by-name/ra/rahasher/package.nix
+++ b/pkgs/by-name/ra/rahasher/package.nix
@@ -7,14 +7,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rahasher";
-  version = "1.8.3";
+  version = "1.8.4";
 
   src = fetchFromGitHub {
     owner = "LeXofLeviafan";
     repo = "RAHasher";
     rev = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-PitP2MUNwkcCwNJTet3D+A4/RTWp7Xl5Fpc63o5KRFc=";
+    hash = "sha256-3nFp9z55juPOteZ2wtb4+Ut/mCm93c/2G3Bgf6f3h8U=";
   };
 
   # The upstream Makefile derives src/RA_BuildVer.h from `.git/HEAD` by
