From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] free42: 3.3.11 -> 3.3.12
Date: Sun, 10 May 2026 09:51:47 +0000
Message-ID: <518632.patch.f81dd269cc17@nixpkgs.nixlore.dev>
In-Reply-To: <518632@nixpkgs.nixlore.dev>
References: <518632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518632/commits/f81dd269cc1743aa299a13b78748089f271859b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/free42/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/free42/package.nix b/pkgs/by-name/fr/free42/package.nix
index 0e237120cb03..a38818417b30 100644
--- a/pkgs/by-name/fr/free42/package.nix
+++ b/pkgs/by-name/fr/free42/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "free42";
-  version = "3.3.11";
+  version = "3.3.12";
 
   src = fetchurl {
     url = "https://thomasokken.com/free42/upstream/free42-nologo-${finalAttrs.version}.tgz";
-    hash = "sha256-Y9tV06K+1tZmoNBLS5tsOoLPjS2unTe8c0AYkHgDVVo=";
+    hash = "sha256-Ybr5IwqYBIXGWcLBM2drKuN2NDBta299X/3hvzvGPeU=";
   };
 
   nativeBuildInputs = [
