From: "Duncan Steele" <steeleduncan@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] objfw: try without autogen
Date: Mon, 23 Mar 2026 08:09:21 +0000
Message-ID: <502473.patch.3d5b6fb88e8c@nixpkgs.nixlore.dev>
In-Reply-To: <502473@nixpkgs.nixlore.dev>
References: <502473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502473/commits/3d5b6fb88e8c1ddb7c08176d960319d83031d520
X-GitHub-Login: steeleduncan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/objfw/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ob/objfw/package.nix b/pkgs/by-name/ob/objfw/package.nix
index 0ddcc1fc0795..d201aeecf1c7 100644
--- a/pkgs/by-name/ob/objfw/package.nix
+++ b/pkgs/by-name/ob/objfw/package.nix
@@ -1,6 +1,5 @@
 {
   autoconf,
-  autogen,
   automake,
   clangStdenv,
   fetchfossil,
@@ -21,7 +20,6 @@ clangStdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     automake
-    autogen
     autoconf
   ];
 
