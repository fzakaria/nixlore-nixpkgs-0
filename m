From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Revert "frugally-deep: 0.15.24-p0 -> 0.18.2-unstable-2025-06-16"
Date: Sat, 20 Sep 2025 14:02:38 +0000
Message-ID: <444645.patch.d78ce0ec3e48@nixpkgs.nixlore.dev>
In-Reply-To: <444645@nixpkgs.nixlore.dev>
References: <444645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444645/commits/d78ce0ec3e483c8282245cb568b52d8b711850c4
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 6a3c66c52ddd54af8b7202d902881910e044adca.
---
 pkgs/by-name/fr/frugally-deep/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frugally-deep/package.nix b/pkgs/by-name/fr/frugally-deep/package.nix
index 4f2d31f0e634..7435378c68f4 100644
--- a/pkgs/by-name/fr/frugally-deep/package.nix
+++ b/pkgs/by-name/fr/frugally-deep/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "frugally-deep";
-  version = "0.18.2-unstable-2025-06-16";
+  version = "0.15.24-p0";
 
   src = fetchFromGitHub {
     owner = "Dobiasd";
     repo = "frugally-deep";
-    rev = "30a4ce4c932ca810a5a77c4ab943a520bb1048fe";
-    hash = "sha256-tcwCRSHhN61ZFDFVQ/GItvgSSjeLSbFDoNMqwswtvto=";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-yg2SMsYOOSOgsdwIH1bU3iPM45z6c7WeIrgOddt3um4=";
   };
 
   nativeBuildInputs = [
