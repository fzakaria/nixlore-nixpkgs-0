From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] etlegacy-unwrapped: 2.84.0 -> 2.85.0
Date: Mon, 24 Aug 2026 10:11:17 +0000
Message-ID: <556027.patch.ade409612fab@nixpkgs.nixlore.dev>
In-Reply-To: <556027@nixpkgs.nixlore.dev>
References: <556027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556027/commits/ade409612faba3f7d3f7bbdda8150e80639d91b6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/etlegacy/etlegacy/compare/v2.84.0...v2.85.0
---
 pkgs/by-name/et/etlegacy-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/et/etlegacy-unwrapped/package.nix b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
index 25b878fa6369..81c0bd7aeaad 100644
--- a/pkgs/by-name/et/etlegacy-unwrapped/package.nix
+++ b/pkgs/by-name/et/etlegacy-unwrapped/package.nix
@@ -22,7 +22,7 @@
   versionCheckHook,
 }:
 let
-  version = "2.84.0";
+  version = "2.85.0";
   fakeGit = writeScriptBin "git" ''
     if [ "$1" = "describe" ]; then
       echo "${version}"
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     owner = "etlegacy";
     repo = "etlegacy";
     tag = "v${version}";
-    hash = "sha256-E1eR0OIfXn2QkSGYNu1JFXDIVrkz+pxM7IU0GVkvAFQ=";
+    hash = "sha256-oOgoM5BLBnmrmbdXFGYkVcQLYq8tVpLgnzJXax7g3vI=";
   };
 
   nativeBuildInputs = [
