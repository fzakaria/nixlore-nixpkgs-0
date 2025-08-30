From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] rime-zhwiki: 20240909 -> 20250823
Date: Sat, 30 Aug 2025 22:04:48 +0000
Message-ID: <438731.patch.94f30739d23f@nixpkgs.nixlore.dev>
In-Reply-To: <438731@nixpkgs.nixlore.dev>
References: <438731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438731/commits/94f30739d23f62ee3d6f021bd8ff8cc2f4c455e9
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rime-zhwiki/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rime-zhwiki/package.nix b/pkgs/by-name/ri/rime-zhwiki/package.nix
index 95fba1f22899..1aaf9b2db16f 100644
--- a/pkgs/by-name/ri/rime-zhwiki/package.nix
+++ b/pkgs/by-name/ri/rime-zhwiki/package.nix
@@ -5,10 +5,10 @@
 }:
 stdenvNoCC.mkDerivation {
   pname = "rime-zhwiki";
-  version = "20240909";
+  version = "20250823";
   src = fetchurl {
-    url = "https://github.com/felixonmars/fcitx5-pinyin-zhwiki/releases/download/0.2.5/zhwiki-20240909.dict.yaml";
-    hash = "sha256-ZQ8orW7jEbPtOEvYYxdnTJGTwdXVZBEWjUMYR93vOCE=";
+    url = "https://github.com/felixonmars/fcitx5-pinyin-zhwiki/releases/download/0.2.5/zhwiki-20250823.dict.yaml";
+    hash = "sha256-on8oYS/5K24R1wWhsz276B6hA7rHVd124uFHx2Ent70=";
   };
 
   dontUnpack = true;
