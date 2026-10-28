From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] werf-bin: 3.11.0 -> 3.12.1
Date: Wed, 28 Oct 2026 00:45:23 +0000
Message-ID: <579869.patch.9d4fcabc33f0@nixpkgs.nixlore.dev>
In-Reply-To: <579869@nixpkgs.nixlore.dev>
References: <579869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579869/commits/9d4fcabc33f08cf0a21cbd51489b5f2490773bd7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/werf-bin/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/werf-bin/package.nix b/pkgs/by-name/we/werf-bin/package.nix
index 5bb6cbceb505..305277b584ae 100644
--- a/pkgs/by-name/we/werf-bin/package.nix
+++ b/pkgs/by-name/we/werf-bin/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "werf-bin";
-  version = "3.11.0";
+  version = "3.12.1";
   __structuredAttrs = true;
 
   src =
@@ -18,15 +18,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     {
       aarch64-darwin = fetchurl {
         url = mkUrl "darwin-arm64";
-        hash = "sha256-/J5F4X2yYc/5yTnt5Q11gYuI1nd4aplNdAQpS0/FxiA=";
+        hash = "sha256-mOccviRNa7qXIyD7PtYVLeNlzuWARh7cTEyGaHdGDVY=";
       };
       aarch64-linux = fetchurl {
         url = mkUrl "linux-arm64";
-        hash = "sha256-srSS7d/9w68IGBR4XQ7ByY9AFktD+yT9h9O8dodWLCE=";
+        hash = "sha256-52jN0fAlFkgGTF7K7JKxM89ZCny9R8Ibc6S2kuYCuaA=";
       };
       x86_64-linux = fetchurl {
         url = mkUrl "linux-amd64";
-        hash = "sha256-wiyCR76ztRjE4dQXEtUt82x7XPrrrB+dlsez7D01j1o=";
+        hash = "sha256-yIvN9jIOc4iH/K++/gYO3C09tPtWYsdmilHTg47Wtvc=";
       };
     }
     .${system} or (throw "Unsupported system: ${system}");
