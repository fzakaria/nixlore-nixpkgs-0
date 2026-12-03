From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] directx-shader-compiler: 1.10.2605.37 -> 1.10.2611
Date: Thu, 03 Dec 2026 02:08:03 +0000
Message-ID: <596887.patch.cc140b2b79f1@nixpkgs.nixlore.dev>
In-Reply-To: <596887@nixpkgs.nixlore.dev>
References: <596887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596887/commits/cc140b2b79f1efb5abd78ab43cc68669b6dc26b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/directx-shader-compiler/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/directx-shader-compiler/package.nix b/pkgs/by-name/di/directx-shader-compiler/package.nix
index b4250a6fd423..a8de7387484e 100644
--- a/pkgs/by-name/di/directx-shader-compiler/package.nix
+++ b/pkgs/by-name/di/directx-shader-compiler/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "directx-shader-compiler";
-  version = "1.10.2605.37";
+  version = "1.10.2611";
 
   # Put headers in dev, there are lot of them which aren't necessary for
   # using the compiler binary.
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "microsoft";
     repo = "DirectXShaderCompiler";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-RWWL1vbOAY7sps73AdbwWIT/mRWeykr8c2WfNg8ut1s=";
+    hash = "sha256-ueMYIyWcvCkXqTZojXQ0kZGA67qIgtm3bQnau3Mriks=";
     fetchSubmodules = true;
   };
 
