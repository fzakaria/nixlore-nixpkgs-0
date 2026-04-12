From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] messer-slim: 5.1 -> 5.2
Date: Sun, 12 Apr 2026 19:33:30 +0000
Message-ID: <509348.patch.0d4db066bf05@nixpkgs.nixlore.dev>
In-Reply-To: <509348@nixpkgs.nixlore.dev>
References: <509348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509348/commits/0d4db066bf05fa02713ee58201ecc75e81f63a10
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/messer-slim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/messer-slim/package.nix b/pkgs/by-name/me/messer-slim/package.nix
index 93f74a7820e9..9286f7db11bb 100644
--- a/pkgs/by-name/me/messer-slim/package.nix
+++ b/pkgs/by-name/me/messer-slim/package.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "5.1";
+  version = "5.2";
   pname = "messer-slim";
 
   src = fetchFromGitHub {
     owner = "MesserLab";
     repo = "SLiM";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-E1GxHdzY/5bxy8+ur3+/dheDOrmWaOrNcYDNSaY9cMU=";
+    hash = "sha256-gZd++3puztnjFjnc0GlkpZWG2oZlzY4I+8fOW5G8vWY=";
   };
 
   nativeBuildInputs = [
