From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bb-launcher: 16.12 -> 16.13
Date: Mon, 09 Nov 2026 17:50:58 +0000
Message-ID: <585607.patch.8afdafcf42ab@nixpkgs.nixlore.dev>
In-Reply-To: <585607@nixpkgs.nixlore.dev>
References: <585607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585607/commits/8afdafcf42ab6cbe3062d2a0608a4e65011f32b6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bb-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bb-launcher/package.nix b/pkgs/by-name/bb/bb-launcher/package.nix
index 9d15c4961045..7d9f9edc77f8 100644
--- a/pkgs/by-name/bb/bb-launcher/package.nix
+++ b/pkgs/by-name/bb/bb-launcher/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bb-launcher";
-  version = "16.12";
+  version = "16.13";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rainmakerv3";
     repo = "BB_Launcher";
     tag = "Release${finalAttrs.version}";
-    hash = "sha256-W6La/VGcssN1vLKSGYGydaUXkYJjzqj+CKqWituO4GU=";
+    hash = "sha256-E0hEhkvE6+VbjimW6JkpI9uBcQwTBrdPozuaIbB4E18=";
 
     # qmicroz is the only external left after unbundle-externals.patch, and
     # qtstatic is a big prebuilt Qt for Windows only, so free some disk space.
