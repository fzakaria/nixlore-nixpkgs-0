From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.calligra: remove deprecated patch
Date: Sat, 01 Aug 2026 19:35:58 +0000
Message-ID: <548178.patch.2dfd8499fc35@nixpkgs.nixlore.dev>
In-Reply-To: <548178@nixpkgs.nixlore.dev>
References: <548178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548178/commits/2dfd8499fc3541b91a8648a8f0adbf4e83a9f03c
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/calligra/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/kde/gear/calligra/default.nix b/pkgs/kde/gear/calligra/default.nix
index cbd17e8fc688..4e816b99551e 100644
--- a/pkgs/kde/gear/calligra/default.nix
+++ b/pkgs/kde/gear/calligra/default.nix
@@ -1,7 +1,6 @@
 {
   mkKdeDerivation,
   lib,
-  fetchpatch,
   boost,
   eigen,
   gsl,
@@ -27,14 +26,6 @@
 mkKdeDerivation {
   pname = "calligra";
 
-  patches = [
-    # Fix build with Poppler 26.04
-    (fetchpatch {
-      url = "https://invent.kde.org/office/calligra/-/commit/e9aae90db47ca87d639b8f2b17ec75c1b6093e27.patch";
-      hash = "sha256-V21Bw0xV/E4a9v8Yrt0vZ3AU1LJFHul1k92u+nsp85I=";
-    })
-  ];
-
   extraBuildInputs = [
     boost
     eigen
