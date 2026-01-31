From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aprx: fix build with gcc 15
Date: Sat, 31 Jan 2026 06:58:45 +0000
Message-ID: <485570.patch.31febb1eb93f@nixpkgs.nixlore.dev>
In-Reply-To: <485570@nixpkgs.nixlore.dev>
References: <485570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485570/commits/31febb1eb93f64d9c0a97c727c5f4167b3be8a40
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aprx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ap/aprx/package.nix b/pkgs/by-name/ap/aprx/package.nix
index 690540326d52..2234546d1329 100644
--- a/pkgs/by-name/ap/aprx/package.nix
+++ b/pkgs/by-name/ap/aprx/package.nix
@@ -22,6 +22,7 @@ stdenv.mkDerivation {
     "-fcommon"
     "-O2"
     "-Wno-implicit-int" # clang, gcc 14
+    "-std=gnu17" # gcc 15
   ];
 
   configureFlags = [
