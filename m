From: "Kiran Rubin" <xor@vavakado.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] rakudo: 2026.07 -> 2026.09
Date: Sat, 14 Nov 2026 12:50:00 +0000
Message-ID: <588154.patch.b92fe4c201a8@nixpkgs.nixlore.dev>
In-Reply-To: <588154@nixpkgs.nixlore.dev>
References: <588154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588154/commits/b92fe4c201a8c76dca5dff95afeed9035175b1ee
X-GitHub-Login: vavakado
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rakudo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rakudo/package.nix b/pkgs/by-name/ra/rakudo/package.nix
index cf97d034e872..7171a25ed378 100644
--- a/pkgs/by-name/ra/rakudo/package.nix
+++ b/pkgs/by-name/ra/rakudo/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rakudo";
-  version = "2026.07";
+  version = "2026.09";
 
   # nixpkgs-update: no auto update
   src = fetchFromGitHub {
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     repo = "rakudo";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-kdMxxUvQOmIjoJzaPVcipzIQAHsdL3J6k623FzcLJgY=";
+    hash = "sha256-osbAAdIIz5xZTjHznl1+1pi9l3gDV6mSSTxRLdLUALs=";
   };
 
   postPatch = ''
