From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chromaprint: remove unused cmakeFlag
Date: Sat, 02 May 2026 20:29:48 +0000
Message-ID: <515959.patch.317f2ab6dbf7@nixpkgs.nixlore.dev>
In-Reply-To: <515959@nixpkgs.nixlore.dev>
References: <515959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515959/commits/317f2ab6dbf74913bc1c2c59492b176192700012
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chromaprint/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ch/chromaprint/package.nix b/pkgs/by-name/ch/chromaprint/package.nix
index 70e5fd0e8b8a..2c9e19069f50 100644
--- a/pkgs/by-name/ch/chromaprint/package.nix
+++ b/pkgs/by-name/ch/chromaprint/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
   hardeningDisable = [ "trivialautovarinit" ];
 
   cmakeFlags = [
-    (lib.cmakeBool "BUILD_EXAMPLES" withExamples)
     (lib.cmakeBool "BUILD_TOOLS" withTools)
   ]
   ++ lib.optionals (!finalAttrs.finalPackage.doCheck) [
