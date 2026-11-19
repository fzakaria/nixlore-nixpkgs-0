From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maddy: 0.9.7 -> 0.9.8
Date: Thu, 19 Nov 2026 21:55:57 +0000
Message-ID: <590623.patch.04d8c89407eb@nixpkgs.nixlore.dev>
In-Reply-To: <590623@nixpkgs.nixlore.dev>
References: <590623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590623/commits/04d8c89407eb106fad00dc0115d0abd8b5e5dcfd
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/foxcpp/maddy/compare/v0.9.7...v0.9.8
(cherry picked from commit 33b1f9158fb846ce00bfff3be44983e87aa6a14c)
---
 pkgs/by-name/ma/maddy/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/maddy/package.nix b/pkgs/by-name/ma/maddy/package.nix
index 93a261c98cb5..1c0a8a794a49 100644
--- a/pkgs/by-name/ma/maddy/package.nix
+++ b/pkgs/by-name/ma/maddy/package.nix
@@ -12,16 +12,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "maddy";
-  version = "0.9.7";
+  version = "0.9.8";
 
   src = fetchFromGitHub {
     owner = "foxcpp";
     repo = "maddy";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-2FjuyIqI/tLX79m+E+2ev0yZwF0JNF3hlGtANmS8Xg8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ngpfFDuCq1AK3bFNcEEjvad0n8R3v6disBvuu6dey9Q=";
   };
 
-  vendorHash = "sha256-3f7FKtZpTTjvL6HRdSyivJe+QrMtzSkwJv81wNxRWqk=";
+  vendorHash = "sha256-C37OlonhH/aKTdixEhfcEQBkSVk2mz0w9HyDDuEQARU=";
 
   tags = [ "libpam" ];
 
@@ -75,6 +75,7 @@ buildGoModule (finalAttrs: {
   meta = {
     description = "Composable all-in-one mail server";
     homepage = "https://maddy.email";
+    changelog = "https://github.com/foxcpp/maddy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ nickcao ];
     mainProgram = "maddy";
