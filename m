From: "yvnth" <yashupress@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaybg: add yvnth as maintainer
Date: Fri, 28 Aug 2026 12:57:22 +0000
Message-ID: <557375.patch.b08f4a7ebcb7@nixpkgs.nixlore.dev>
In-Reply-To: <557375@nixpkgs.nixlore.dev>
References: <557375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557375/commits/b08f4a7ebcb7a3737f439cd54a2460c68a4b1edd
X-GitHub-Login: yvnth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaybg/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 7c8cd1d8622e..21ba2a7d480d 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ByocNDqkv1ufN3Rr5yrfGkN5zS+Cw1e8QLQ+5opc1K4=";
   };
 
+  __structuredAttrs = true;
   strictDeps = true;
   depsBuildBuild = [ pkg-config ];
   nativeBuildInputs = [
@@ -82,6 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "swaybg";
     maintainers = with lib.maintainers; [
       ryan4yin
+      yvnth
     ];
     platforms = lib.platforms.linux ++ lib.platforms.freebsd;
   };
