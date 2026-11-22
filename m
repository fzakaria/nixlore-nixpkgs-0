From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] mint-cursor-themes: 1.0.2 -> 1.0.3
Date: Sun, 22 Nov 2026 15:05:39 +0000
Message-ID: <591760.patch.c8c5c530d927@nixpkgs.nixlore.dev>
In-Reply-To: <591760@nixpkgs.nixlore.dev>
References: <591760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591760/commits/c8c5c530d92738256ead5195080723bc5f2d0c38
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/linuxmint/mint-cursor-themes/compare/d2c1428b499a347c291dafb13c89699fdbdd4be7...55d7d8f80ccaaab4d7b623050a885e9954969491
---
 pkgs/by-name/mi/mint-cursor-themes/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mint-cursor-themes/package.nix b/pkgs/by-name/mi/mint-cursor-themes/package.nix
index f85f720bcfc6..a6d01a8820ba 100644
--- a/pkgs/by-name/mi/mint-cursor-themes/package.nix
+++ b/pkgs/by-name/mi/mint-cursor-themes/package.nix
@@ -6,14 +6,14 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mint-cursor-themes";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "mint-cursor-themes";
     # They don't really do tags, this is just a named commit.
-    rev = "d2c1428b499a347c291dafb13c89699fdbdd4be7";
-    hash = "sha256-i2Wf+OKwal9G5hkcAdmGSgX6txu1AHajqqPJdhpJoA0=";
+    rev = "55d7d8f80ccaaab4d7b623050a885e9954969491";
+    hash = "sha256-bwxhUVYNESS2GIy3rp0BRQB1+peoJ1T3HLYgg0zj3XU=";
   };
 
   installPhase = ''
