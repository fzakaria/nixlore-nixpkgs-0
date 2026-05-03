From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/31] argbash: remove redundant line
Date: Sun, 03 May 2026 15:22:58 +0000
Message-ID: <516135.patch.e264b51290d3@nixpkgs.nixlore.dev>
In-Reply-To: <516135@nixpkgs.nixlore.dev>
References: <516135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516135/commits/e264b51290d30dd3ccd386c25e17078c9f94e56b
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argbash/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ar/argbash/package.nix b/pkgs/by-name/ar/argbash/package.nix
index 4a4eb2ec8b69..7a2729eeb442 100644
--- a/pkgs/by-name/ar/argbash/package.nix
+++ b/pkgs/by-name/ar/argbash/package.nix
@@ -21,8 +21,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   postPatch = ''
     patchShebangs .
-    substituteInPlace resources/Makefile \
-      --replace '/bin/bash' "${runtimeShell}"
   '';
 
   nativeBuildInputs = [
