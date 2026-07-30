From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eden: add wrapGAppsHook3 to nativeBuildInputs
Date: Thu, 30 Jul 2026 21:22:39 +0000
Message-ID: <547553.patch.fd383c0e1f2c@nixpkgs.nixlore.dev>
In-Reply-To: <547553@nixpkgs.nixlore.dev>
References: <547553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547553/commits/fd383c0e1f2c652e77e0d5fa344a96e2e56f1bae
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/eden/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ed/eden/package.nix b/pkgs/by-name/ed/eden/package.nix
index 179f7ec5d6f8..1566a8a4d7bc 100644
--- a/pkgs/by-name/ed/eden/package.nix
+++ b/pkgs/by-name/ed/eden/package.nix
@@ -43,6 +43,7 @@
   zstd,
   writeScript,
   callPackage,
+  wrapGAppsHook3,
 }:
 
 let
@@ -78,6 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     qt6.qttools
     qt6.wrapQtAppsHook
+    wrapGAppsHook3
   ];
 
   buildInputs = [
