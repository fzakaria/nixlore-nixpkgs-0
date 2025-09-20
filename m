From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frugally-deep: 0.15.24-p0 -> 0.18.2-unstable-2025-06-16
Date: Sat, 20 Sep 2025 00:32:54 +0000
Message-ID: <444476.patch.6a3c66c52ddd@nixpkgs.nixlore.dev>
In-Reply-To: <444476@nixpkgs.nixlore.dev>
References: <444476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444476/commits/6a3c66c52ddd54af8b7202d902881910e044adca
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump required for CMake 4 compat.
Upstream haven't tagged since supporting CMake 4.
---
 pkgs/by-name/fr/frugally-deep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
index 7435378c68f4..4f2d31f0e634 100644
--- a/pkgs/by-name/fr/frugally-deep/package.nix
+++ b/pkgs/by-name/fr/frugally-deep/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frugally-deep";
-  version = "0.15.24-p0";
+  version = "0.18.2-unstable-2025-06-16";
 
   src = fetchFromGitHub {
     owner = "Dobiasd";
     repo = "frugally-deep";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-yg2SMsYOOSOgsdwIH1bU3iPM45z6c7WeIrgOddt3um4=";
+    rev = "30a4ce4c932ca810a5a77c4ab943a520bb1048fe";
+    hash = "sha256-tcwCRSHhN61ZFDFVQ/GItvgSSjeLSbFDoNMqwswtvto=";
   };
 
   nativeBuildInputs = [
