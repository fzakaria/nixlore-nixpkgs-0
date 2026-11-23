From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rnnoise-plugin: 1.10 -> 1.22
Date: Mon, 23 Nov 2026 20:58:28 +0000
Message-ID: <592258.patch.8f07aab55c9b@nixpkgs.nixlore.dev>
In-Reply-To: <592258@nixpkgs.nixlore.dev>
References: <592258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592258/commits/8f07aab55c9bcdf29de6dcbda9f1e8dda27f3ed8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnnoise-plugin/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rn/rnnoise-plugin/package.nix b/pkgs/by-name/rn/rnnoise-plugin/package.nix
index 3acad24ef8a5..baf065465d4c 100644
--- a/pkgs/by-name/rn/rnnoise-plugin/package.nix
+++ b/pkgs/by-name/rn/rnnoise-plugin/package.nix
@@ -13,7 +13,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "rnnoise-plugin";
-  version = "1.10";
+  version = "1.22";
   outputs = [
     "out"
     "ladspa"
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "werman";
     repo = "noise-suppression-for-voice";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-sfwHd5Fl2DIoGuPDjELrPp5KpApZJKzQikCJmCzhtY8=";
+    sha256 = "sha256-gUNU35yrJd4t2RenPH4IwBnZtV8kd05nwVT1vzokkzM=";
   };
 
   nativeBuildInputs = [
