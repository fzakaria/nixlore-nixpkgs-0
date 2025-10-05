From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] functionalplus: 0.2.25 -> 0.2.27
Date: Sun, 05 Oct 2025 23:04:34 +0000
Message-ID: <448974.patch.ee5a85e210de@nixpkgs.nixlore.dev>
In-Reply-To: <448974@nixpkgs.nixlore.dev>
References: <448974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448974/commits/ee5a85e210de7bdca9e4d0a0c6a74cffe285d278
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/functionalplus/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/functionalplus/package.nix b/pkgs/by-name/fu/functionalplus/package.nix
index 4521f5d81e87..c954005ebc05 100644
--- a/pkgs/by-name/fu/functionalplus/package.nix
+++ b/pkgs/by-name/fu/functionalplus/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "functionalplus";
-  version = "0.2.25";
+  version = "0.2.27";
 
   src = fetchFromGitHub {
     owner = "Dobiasd";
     repo = "FunctionalPlus";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-eKCOi5g8YdKgxaI/mLlqB2m1zwrU9DOSrQF+PW2DBBQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-LlWdzxfFkbfkb9wAmpb86Ah97pWlW3w7DdW6JPu1xdc=";
   };
 
   nativeBuildInputs = [ cmake ];
