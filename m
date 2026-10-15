From: "Alex" <code@223740.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Enable ObjC and ObjCpp languages for all platforms
Date: Thu, 15 Oct 2026 12:55:25 +0000
Message-ID: <574447.patch.ecc893c21c2d@nixpkgs.nixlore.dev>
In-Reply-To: <574447@nixpkgs.nixlore.dev>
References: <574447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574447/commits/ecc893c21c2d8bad60f5b8f1000c784b97e362dd
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 355b5a55d852..80f33b8e6fb9 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -9,8 +9,8 @@
   langCC ? true,
   langFortran ? false,
   langAda ? false,
-  langObjC ? stdenv.targetPlatform.isDarwin,
-  langObjCpp ? stdenv.targetPlatform.isDarwin,
+  langObjC ? true,
+  langObjCpp ? true,
   langGo ? false,
   reproducibleBuild ? true,
   profiledCompiler ? false,
