From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] codemark: 0.7.23 -> 0.7.24
Date: Sun, 19 Jul 2026 09:33:02 +0000
Message-ID: <543462.patch.bb56b80d3e0b@nixpkgs.nixlore.dev>
In-Reply-To: <543462@nixpkgs.nixlore.dev>
References: <543462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543462/commits/bb56b80d3e0b8a4d254cb1dac6df2a132a451356
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/co/codemark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codemark/package.nix b/pkgs/by-name/co/codemark/package.nix
index 39249a8b6058..06d2b6240dd9 100644
--- a/pkgs/by-name/co/codemark/package.nix
+++ b/pkgs/by-name/co/codemark/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codemark-cli";
-  version = "0.7.23";
+  version = "0.7.24";
   __structuredAttrs = true;
   src = fetchFromGitHub {
     owner = "DanielCardonaRojas";
     repo = "codemark";
     tag = finalAttrs.version;
-    sha256 = "sha256-0BlhLWmTFqhTVH2kELOLxqPkq2M8rZAUTUyyyDjkNIk=";
+    sha256 = "sha256-Weh7JRAwUImFfcPU6bSqC+W11+Z5q5oPxXv60RzEuWw=";
   };
 
-  cargoHash = "sha256-Lv29aqMhTgbmD72pxwEE2PUlF6xSV1cVR1RNpuTgGvk=";
+  cargoHash = "sha256-dROHNUF3qDsohMTTb/1pwHjjUslWfOBx82jOgefjPH8=";
 
   # I was not able to disable the failing checks when packaging
   # Feel free to fix
