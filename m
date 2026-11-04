From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] babashka-unwrapped: 1.13.226 -> 1.13.229
Date: Wed, 04 Nov 2026 03:43:42 +0000
Message-ID: <582976.patch.9fb165e88ecd@nixpkgs.nixlore.dev>
In-Reply-To: <582976@nixpkgs.nixlore.dev>
References: <582976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582976/commits/9fb165e88ecdda3219b53db53dae59d8b079373b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babashka-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/babashka-unwrapped/package.nix b/pkgs/by-name/ba/babashka-unwrapped/package.nix
index 8f6e7b5e229d..cce44bab53dd 100644
--- a/pkgs/by-name/ba/babashka-unwrapped/package.nix
+++ b/pkgs/by-name/ba/babashka-unwrapped/package.nix
@@ -10,11 +10,11 @@
 
 buildGraalvmNativeImage (finalAttrs: {
   pname = "babashka-unwrapped";
-  version = "1.13.226";
+  version = "1.13.229";
 
   src = fetchurl {
     url = "https://github.com/babashka/babashka/releases/download/v${finalAttrs.version}/babashka-${finalAttrs.version}-standalone.jar";
-    sha256 = "sha256-reTFr1H+9xBYeqyRoZXPqrR7btW1x4Dy5Bm7ngt8QPQ=";
+    sha256 = "sha256-mhsgcFMA3OWFt4QVBFdshg85QuAcfxG7r8y68e/KtwM=";
   };
 
   nativeBuildInputs = [
