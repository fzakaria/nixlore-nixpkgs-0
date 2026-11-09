From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newsboat: 2.45 -> 2.45.1
Date: Mon, 09 Nov 2026 19:14:12 +0000
Message-ID: <585650.patch.3af62ecfc746@nixpkgs.nixlore.dev>
In-Reply-To: <585650@nixpkgs.nixlore.dev>
References: <585650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585650/commits/3af62ecfc746ba972f03a7c7435cdb529dcd9a65
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/newsboat/newsboat/compare/r2.45...r2.45.1

Changelog: https://github.com/newsboat/newsboat/blob/r2.45.1/CHANGELOG.md
---
 pkgs/by-name/ne/newsboat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/newsboat/package.nix b/pkgs/by-name/ne/newsboat/package.nix
index 3ec056f6b321..e070e3c547b3 100644
--- a/pkgs/by-name/ne/newsboat/package.nix
+++ b/pkgs/by-name/ne/newsboat/package.nix
@@ -21,18 +21,18 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "newsboat";
-  version = "2.45";
+  version = "2.45.1";
 
   src = fetchFromGitHub {
     owner = "newsboat";
     repo = "newsboat";
     tag = "r${finalAttrs.version}";
-    hash = "sha256-3joEytlm0KPLF7hbIG+9X6X+D6ydeLFTRrWf14j3p+E=";
+    hash = "sha256-uZCR1ze0Qt3VgOCROlwtnl+AECUoXzNIIptmXrU28Kg=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-Tp1P/kE21jtM8vxBwy0FmScPU2LTHx9EH6YfhCWn0kE=";
+    hash = "sha256-BrDiaRIBKIX9vMfO9TmRstzQmDqAl6E/Fit7cHNuxqE=";
   };
 
   # allow other ncurses versions on Darwin
