From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kchat: 3.3.5 -> 3.5.1
Date: Sat, 29 Aug 2026 12:40:24 +0000
Message-ID: <557683.patch.f8e2c22ffe80@nixpkgs.nixlore.dev>
In-Reply-To: <557683@nixpkgs.nixlore.dev>
References: <557683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557683/commits/f8e2c22ffe80a739ab4253724cb483a6a949a139
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kchat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
index 1b47a67ec612..66f1b5bc3c10 100644
--- a/pkgs/by-name/kc/kchat/package.nix
+++ b/pkgs/by-name/kc/kchat/package.nix
@@ -6,12 +6,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "kchat";
-  version = "3.3.5";
+  version = "3.5.1";
 
   src = fetchurl {
     url = "https://download.storage5.infomaniak.com/kchat/kchat-desktop-${version}-linux-x86_64.AppImage";
     name = "kchat-${version}.AppImage";
-    hash = "sha256-LwiXX9B4prqSg3ccKXT3h/5D5kawrF7EXt86D5kA0Qc=";
+    hash = "sha256-3vF2a0Ej/io+045SywTKCQSfteTNhxSgoVbb5oAJN1Q=";
   };
 
   extraInstallCommands =
