From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.28.37 -> 1.28.48
Date: Thu, 15 Oct 2026 07:44:55 +0000
Message-ID: <574330.patch.08b7569d0099@nixpkgs.nixlore.dev>
In-Reply-To: <574330@nixpkgs.nixlore.dev>
References: <574330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574330/commits/08b7569d00993dbe02e32777d91da38452e35ee4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 008cd400909c..7e2c664ff1d1 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "remnote";
-  version = "1.28.37";
+  version = "1.28.48";
 
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${finalAttrs.version}.AppImage";
-    hash = "sha256-K972+NFq5qmgeu8+kF5v1TOrP+wg+zHjgnmlveiJyyk=";
+    hash = "sha256-6RZ8FMUxPd0++ec3QA7WO2ybMcmcCzeRVmJGTo0nlZk=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
