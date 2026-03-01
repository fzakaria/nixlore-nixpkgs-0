From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minidsp: set meta.mainProgram
Date: Sun, 01 Mar 2026 17:27:50 +0000
Message-ID: <495560.patch.522fe10724e5@nixpkgs.nixlore.dev>
In-Reply-To: <495560@nixpkgs.nixlore.dev>
References: <495560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495560/commits/522fe10724e549771ac9a66264e8dabe9908339b
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval warning from lib.getExe.
---
 pkgs/by-name/mi/minidsp/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mi/minidsp/package.nix b/pkgs/by-name/mi/minidsp/package.nix
index 46f8e3186958..ec4dd78ef847 100644
--- a/pkgs/by-name/mi/minidsp/package.nix
+++ b/pkgs/by-name/mi/minidsp/package.nix
@@ -30,6 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/mrene/minidsp-rs";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    mainProgram = "minidsp";
     maintainers = [
       lib.maintainers.adamcstephens
       lib.maintainers.mrene
