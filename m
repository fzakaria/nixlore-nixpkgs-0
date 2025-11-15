From: "hustlerone" <nine-ball@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polymc: 8.2-unstable-2026-10-29 -> 8.2-unstable-2026-11-30
Date: Sat, 15 Nov 2025 11:04:25 +0000
Message-ID: <461881.patch.b7d430b168d4@nixpkgs.nixlore.dev>
In-Reply-To: <461881@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881/commits/b7d430b168d42fc980cedfff0f6a04bcc26ecc88
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polymc-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
index a972a44903e8..3438100e6c56 100644
--- a/pkgs/by-name/po/polymc-unwrapped/package.nix
+++ b/pkgs/by-name/po/polymc-unwrapped/package.nix
@@ -30,7 +30,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "polymc-unwrapped";
-  version = "8.2-unstable-2026-10-29";
+  version = "8.2-unstable-2026-11-30";
 
   libnbtplusplus = fetchFromGitHub {
     owner = "PolyMC";
@@ -56,8 +56,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "PolyMC";
     repo = "PolyMC";
-    rev = "5d587c5a6f7d0e5d12d5b6fdc69eb30c0dd4a492";
-    hash = "sha256-ks1YBtSt0JfMQnTpD90c0LvsWZFK3Iry4Ah49HvkCN8=";
+    rev = "3235d919a272adf8f32041c7583530c7497c2e8d";
+    hash = "sha256-Kc5BIEwyO8G9L5F5hHyMMQyJtKMorIC5qNUxce1WHpU=";
   };
 
   nativeBuildInputs = [
