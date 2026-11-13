From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trdl-client: 0.13.0 -> 0.14.1
Date: Fri, 13 Nov 2026 12:37:08 +0000
Message-ID: <587655.patch.a824e8351dc9@nixpkgs.nixlore.dev>
In-Reply-To: <587655@nixpkgs.nixlore.dev>
References: <587655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587655/commits/a824e8351dc94ec0a4bef7b02c64e520117bba75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trdl-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trdl-client/package.nix b/pkgs/by-name/tr/trdl-client/package.nix
index 7a464b668b0a..e89045db99f7 100644
--- a/pkgs/by-name/tr/trdl-client/package.nix
+++ b/pkgs/by-name/tr/trdl-client/package.nix
@@ -6,18 +6,18 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "trdl-client";
-  version = "0.13.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
     owner = "werf";
     repo = "trdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h7L8oe8SbXa0PSAizxpUfkyXW9pm9AX1A7+OkyDZugg=";
+    hash = "sha256-medeiTiG9wHlCAVY0Bub/CGusycvL8Mm8uD1ipc/IUA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/client";
 
-  vendorHash = "sha256-x4P9/BKS+tSHs2/DzeJ3qixs+nsJZOw9dXlQd3LmDNM=";
+  vendorHash = "sha256-7CP6K6wj1Id74DWPbHVnbtO4O0cS2zHwSuaYcRsXjRc=";
 
   subPackages = [ "cmd/trdl" ];
 
