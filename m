From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cherry-studio: 2.2.6 -> 2.2.8
Date: Thu, 10 Dec 2026 16:34:01 +0000
Message-ID: <600406.patch.72f98b79e6db@nixpkgs.nixlore.dev>
In-Reply-To: <600406@nixpkgs.nixlore.dev>
References: <600406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600406/commits/72f98b79e6db02820e973c239f347104cc89a274
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/CherryHQ/cherry-studio/compare/v2.2.6...v2.2.8

Changelog: https://github.com/CherryHQ/cherry-studio/releases/tag/v2.2.8
---
 pkgs/by-name/ch/cherry-studio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/cherry-studio/package.nix b/pkgs/by-name/ch/cherry-studio/package.nix
index 1bffe4ea9355..f963106efe66 100644
--- a/pkgs/by-name/ch/cherry-studio/package.nix
+++ b/pkgs/by-name/ch/cherry-studio/package.nix
@@ -47,13 +47,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cherry-studio";
-  version = "2.2.6";
+  version = "2.2.8";
 
   src = fetchFromGitHub {
     owner = "CherryHQ";
     repo = "cherry-studio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-35/CbftqDMdYsT/pIZmgOXvZ6wnbpWYzKwtSzaqPy/4=";
+    hash = "sha256-CmmhE0iEkm9VPpRzZLsskEgxCW0rcpWloyOf9q9q3Js=";
   };
 
   patches = [
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit pnpm;
     nativeBuildInputs = [ git ];
     fetcherVersion = 5;
-    hash = "sha256-SFcRhEpxESe3reReeA8Ue0Sa08uXA7g1HqWMS50qBBc=";
+    hash = "sha256-d1wpSqC7I6kEiZWrGBv6QXW//asf8zz7yisMHVg3/YM=";
   };
 
   nativeBuildInputs = [
