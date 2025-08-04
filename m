From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shellcheck: 0.10.0 -> 0.11.0
Date: Mon, 04 Aug 2025 13:43:06 +0000
Message-ID: <430929.patch.d73e18e20f27@nixpkgs.nixlore.dev>
In-Reply-To: <430929@nixpkgs.nixlore.dev>
References: <430929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430929/commits/d73e18e20f2783add0a45b5f8d36994ae85b7fb0
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 833c327d6007..05f7d9647212 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -40334,10 +40334,10 @@ self: {
     }:
     mkDerivation {
       pname = "ShellCheck";
-      version = "0.10.0";
-      sha256 = "08bdjcdl457xz2vh8y2w29bcwh1k7sfzyvszln3498vm5m1xn22d";
-      revision = "1";
-      editedCabalFile = "1935jrzy1r3g9cc74b330fmxnz2i1j8hsdk9jnl557qgk6xjqzs7";
+      version = "0.11.0";
+      sha256 = "003lhhmaqbzvddw2im4ki5vz6v4imd8f5cp470gk122p36f2x9w1";
+      revision = "0";
+      editedCabalFile = "0bprmhfwhkr4hmivr7rvf1dgy044327l2fk8gr4frf8lkg7i0lig";
       isLibrary = true;
       isExecutable = true;
       libraryHaskellDepends = [
