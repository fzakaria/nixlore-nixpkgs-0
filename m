From: "Yulxon" <2053395074@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rime-zhwiki: 20250823 -> 20260416
Date: Sun, 06 Sep 2026 16:54:47 +0000
Message-ID: <560604.patch.9117719f1b5b@nixpkgs.nixlore.dev>
In-Reply-To: <560604@nixpkgs.nixlore.dev>
References: <560604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560604/commits/9117719f1b5bdf2ded56c557d3d134ebce816976
X-GitHub-Login: Yulxon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: DeepSeek Harness (deepseek-v4-flash)
---
 pkgs/by-name/ri/rime-zhwiki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rime-zhwiki/package.nix b/pkgs/by-name/ri/rime-zhwiki/package.nix
index 1aaf9b2db16f..7725511744cf 100644
--- a/pkgs/by-name/ri/rime-zhwiki/package.nix
+++ b/pkgs/by-name/ri/rime-zhwiki/package.nix
@@ -5,10 +5,10 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "rime-zhwiki";
-  version = "20250823";
+  version = "20260416";
   src = fetchurl {
-    url = "https://github.com/felixonmars/fcitx5-pinyin-zhwiki/releases/download/0.2.5/zhwiki-20250823.dict.yaml";
-    hash = "sha256-on8oYS/5K24R1wWhsz276B6hA7rHVd124uFHx2Ent70=";
+    url = "https://github.com/felixonmars/fcitx5-pinyin-zhwiki/releases/download/0.3.0/zhwiki-20260416.dict.yaml";
+    hash = "sha256-XBQORi+cAKEZUAt/7A07kn8Pg5IAAafqQI4mdI0J6gc=";
   };
 
   dontUnpack = true;
