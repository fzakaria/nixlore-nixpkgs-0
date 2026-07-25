From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cutecosmic: 0.1-unstable-2026-07-11 -> 0.1-unstable-2026-07-26
Date: Sat, 25 Jul 2026 15:50:49 +0000
Message-ID: <545648.patch.9b30de807427@nixpkgs.nixlore.dev>
In-Reply-To: <545648@nixpkgs.nixlore.dev>
References: <545648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545648/commits/9b30de80742795b2f5c115db92918fdc4c69c761
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cutecosmic/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cutecosmic/package.nix b/pkgs/by-name/cu/cutecosmic/package.nix
index 12835a8cc0f5..4541b3537df6 100644
--- a/pkgs/by-name/cu/cutecosmic/package.nix
+++ b/pkgs/by-name/cu/cutecosmic/package.nix
@@ -15,20 +15,20 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cutecosmic";
-  version = "0.1-unstable-2026-07-11";
+  version = "0.1-unstable-2026-07-26";
 
   src = fetchFromGitHub {
     owner = "IgKh";
     repo = "cutecosmic";
-    rev = "3f518924fbccc1b62f4d9e8db6c9eda7490959c9";
-    hash = "sha256-bombgw+vxn8LQ60ZWMrIJuwejsyJd+2dNkAjQBzVj3w=";
+    rev = "27d816d595536f4c5c845018ba2cf04dd1dd57ff";
+    hash = "sha256-S2rIlMxqOJlrv3HCSrRnszFOerXkonqhoxkpGZlcogA=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}";
     sourceRoot = "${finalAttrs.src.name}/bindings";
-    hash = "sha256-+1z0VoxDeOYSmb7BoFSdrwrfo1mmwkxeuEGP+CGFc8Y=";
+    hash = "sha256-WInS4yY43OlRzGLXYdXUlelzpm+sjBHiyfQNQ+IAM8M=";
   };
 
   cargoRoot = "bindings";
