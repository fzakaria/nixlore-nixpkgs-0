From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt6Packages.ktactilefeedback: put extra-cmake-modules in nativeBuildInputs
Date: Thu, 04 Jun 2026 20:54:25 +0000
Message-ID: <528128.patch.82ac4eef8269@nixpkgs.nixlore.dev>
In-Reply-To: <528128@nixpkgs.nixlore.dev>
References: <528128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528128/commits/82ac4eef826926829dfdf6a6820a4ae28843f1ce
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ktactilefeedback/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/ktactilefeedback/default.nix b/pkgs/development/libraries/ktactilefeedback/default.nix
index 2337b25b289b..5c19f4e08b4e 100644
--- a/pkgs/development/libraries/ktactilefeedback/default.nix
+++ b/pkgs/development/libraries/ktactilefeedback/default.nix
@@ -29,10 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    extra-cmake-modules
   ];
 
   buildInputs = [
-    extra-cmake-modules
     qtbase
     qtmultimedia
   ];
