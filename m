From: "misilelab" <misileminecord@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dart: fix LICENSE conflicting
Date: Sun, 24 Aug 2025 10:19:45 +0000
Message-ID: <436430.patch.0eae23073650@nixpkgs.nixlore.dev>
In-Reply-To: <436430@nixpkgs.nixlore.dev>
References: <436430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436430/commits/0eae23073650cffad6d7f2c12b3f90ec3bac76aa
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: misilelab <misileminecord@gmail.com>
---
 pkgs/development/compilers/dart/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/dart/default.nix b/pkgs/development/compilers/dart/default.nix
index 217bbeab0c46..c8b3b5c263ab 100644
--- a/pkgs/development/compilers/dart/default.nix
+++ b/pkgs/development/compilers/dart/default.nix
@@ -26,6 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
 
+    rm LICENSE
     cp -R . $out
   ''
   + lib.optionalString (stdenv.hostPlatform.isLinux) ''
