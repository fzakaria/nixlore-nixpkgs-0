From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mlterm: 3.9.4 -> 3.9.4-unstable-2025-12-30
Date: Fri, 02 Jan 2026 04:54:42 +0000
Message-ID: <476122.patch.6df6566adb8d@nixpkgs.nixlore.dev>
In-Reply-To: <476122@nixpkgs.nixlore.dev>
References: <476122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476122/commits/6df6566adb8d5812b49967df3d213eaab6042475
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ml/mlterm/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
index aad72f74a164..b92df0184d2e 100644
--- a/pkgs/by-name/ml/mlterm/package.nix
+++ b/pkgs/by-name/ml/mlterm/package.nix
@@ -101,13 +101,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "mlterm";
-  version = "3.9.4";
+  version = "3.9.4-unstable-2025-12-30";
 
   src = fetchFromGitHub {
     owner = "arakiken";
     repo = "mlterm";
-    tag = finalAttrs.version;
-    sha256 = "sha256-YogapVTmW4HAyVgvhR4ZvW4Q6v0kGiW11CCxN6SpPCY=";
+    rev = "02f1464de738d70d5e33d6ba125751d138402530";
+    sha256 = "sha256-3a8QpWqEqwFpa6GaIuIPi3l3N2fEptcJK+unFu+nZBk=";
   };
 
   nativeBuildInputs = [
