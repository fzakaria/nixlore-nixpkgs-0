From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jasp-desktop: 0.98.1 -> 0.99.0
Date: Wed, 21 Oct 2026 19:28:13 +0000
Message-ID: <576964.patch.69a230c6c5a8@nixpkgs.nixlore.dev>
In-Reply-To: <576964@nixpkgs.nixlore.dev>
References: <576964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576964/commits/69a230c6c5a8263d02cabf53d047753fd418c6fd
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jasp-desktop/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ja/jasp-desktop/package.nix b/pkgs/by-name/ja/jasp-desktop/package.nix
index bff37a1d5bd9..87819dbbbb4d 100644
--- a/pkgs/by-name/ja/jasp-desktop/package.nix
+++ b/pkgs/by-name/ja/jasp-desktop/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jasp-desktop";
-  version = "0.98.1";
+  version = "0.99.0";
   src = fetchFromGitHub {
     owner = "jasp-stats";
     repo = "jasp-desktop";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-73RxbWVa03V6MdcW9k4Hv8EBsSNw0Feg91SioWLgC5U=";
+    hash = "sha256-txOI5OR+nIiBETx7gu3UgQCR6wLNy061BPcHe9wOoOM=";
   };
 
   patches = [
@@ -67,8 +67,9 @@ stdenv.mkDerivation (finalAttrs: {
 
     qt6.qtbase
     qt6.qtdeclarative
-    qt6.qtwebengine
     qt6.qthttpserver
+    qt6.qtnetworkauth
+    qt6.qtwebengine
   ];
 
   # needed so that the linker can find libRInside.so
