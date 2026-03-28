From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmrig-proxy: 6.24.0 -> 6.26.0
Date: Sat, 28 Mar 2026 18:37:12 +0000
Message-ID: <504445.patch.c4c48281519a@nixpkgs.nixlore.dev>
In-Reply-To: <504445@nixpkgs.nixlore.dev>
References: <504445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504445/commits/c4c48281519a3a36f1e059c5ae43c209a86e0761
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmrig-proxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xm/xmrig-proxy/package.nix b/pkgs/by-name/xm/xmrig-proxy/package.nix
index 70af5d2d7337..88da1b049cbb 100644
--- a/pkgs/by-name/xm/xmrig-proxy/package.nix
+++ b/pkgs/by-name/xm/xmrig-proxy/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xmrig-proxy";
-  version = "6.24.0";
+  version = "6.26.0";
 
   src = fetchFromGitHub {
     owner = "xmrig";
     repo = "xmrig-proxy";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-4Kqxf9i5OTplWg72ihTJ4QHvwWC8r73EACErYNZ7wjc=";
+    hash = "sha256-9Zv21O9/8KmtYL8XXHOwCrdrCe+3y2Uzd9XEGTcjL0c=";
   };
 
   postPatch = ''
