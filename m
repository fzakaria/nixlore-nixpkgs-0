From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdl-client: 0.14.1 -> 0.14.2
Date: Wed, 02 Dec 2026 14:07:26 +0000
Message-ID: <596614.patch.6ae9a6727a6c@nixpkgs.nixlore.dev>
In-Reply-To: <596614@nixpkgs.nixlore.dev>
References: <596614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596614/commits/6ae9a6727a6c85b6fe0a1edf5ed6c1cfa857fccd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdl-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trdl-client/package.nix b/pkgs/by-name/tr/trdl-client/package.nix
index e89045db99f7..e3515f4488db 100644
--- a/pkgs/by-name/tr/trdl-client/package.nix
+++ b/pkgs/by-name/tr/trdl-client/package.nix
@@ -6,18 +6,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "trdl-client";
-  version = "0.14.1";
+  version = "0.14.2";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "trdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-medeiTiG9wHlCAVY0Bub/CGusycvL8Mm8uD1ipc/IUA=";
+    hash = "sha256-T1c8mfcLw5p3YvGrW5tTqpX1aACrNsX2COsTsqiuDX8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
 
-  vendorHash = "sha256-7CP6K6wj1Id74DWPbHVnbtO4O0cS2zHwSuaYcRsXjRc=";
+  vendorHash = "sha256-MEcoHb3EPDiag3AiBnYvgYN4EJdF1cURH1rmMT3EDw0=";
 
   subPackages = [ "cmd/trdl" ];
 
