From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-watch: 1.2.6 -> 1.2.8
Date: Wed, 07 Oct 2026 18:33:13 +0000
Message-ID: <571458.patch.45dc6709acd4@nixpkgs.nixlore.dev>
In-Reply-To: <571458@nixpkgs.nixlore.dev>
References: <571458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571458/commits/45dc6709acd4a490c1b08335bc0e5f92ed70a466
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/elm/packages/elm-watch/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
index a3509b89192d..7ed7f0d6d4ae 100644
--- a/pkgs/development/compilers/elm/packages/elm-watch/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
@@ -8,7 +8,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "elm-watch";
-  version = "1.2.6";
+  version = "1.2.8";
 
   inherit nodejs;
 
@@ -16,11 +16,11 @@ buildNpmPackage (finalAttrs: {
     owner = "lydell";
     repo = "elm-watch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qfKXbONIqlfv9joAMhAxGMinfHaZvKEz2FL6YFl7OSI=";
+    hash = "sha256-AosI/d9sFHI/vRXNE0xNwsewYeSntfgpgAEwyu0isns=";
     fetchSubmodules = true;
   };
 
-  npmDepsHash = "sha256-ae4bUl5/GGAtYR7cc8om3C4/XjCUe8v3sWpIhIXBGV8=";
+  npmDepsHash = "sha256-zZsddyXGff3mKGAhg0az41I27mH0TApkRU38KBf8bQM=";
 
   npmFlags = [ "--ignore-scripts" ];
 
