From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] unicode-emoji: update license
Date: Tue, 04 Aug 2026 13:10:17 +0000
Message-ID: <549138.patch.ebec9ae3b7fa@nixpkgs.nixlore.dev>
In-Reply-To: <549138@nixpkgs.nixlore.dev>
References: <549138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549138/commits/ebec9ae3b7faa7a2b4e484fad670d3f45a6454c0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unicode-emoji/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unicode-emoji/package.nix b/pkgs/by-name/un/unicode-emoji/package.nix
index f78b6b088c1e..92ada1b95df7 100644
--- a/pkgs/by-name/un/unicode-emoji/package.nix
+++ b/pkgs/by-name/un/unicode-emoji/package.nix
@@ -59,7 +59,7 @@ symlinkJoin {
   meta = {
     description = "Unicode Emoji Data Files";
     homepage = "https://home.unicode.org/emoji/";
-    license = lib.licenses.unicode-dfs-2016;
+    license = lib.licenses.unicode-30;
     platforms = lib.platforms.all;
   };
 }
