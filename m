From: "Frede Braendstrup" <frederikbraendstrup@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jan: 0.6.6 -> 0.6.8
Date: Sun, 10 Aug 2025 19:43:04 +0000
Message-ID: <432606.patch.358735dc70a4@nixpkgs.nixlore.dev>
In-Reply-To: <432606@nixpkgs.nixlore.dev>
References: <432606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432606/commits/358735dc70a45f267ee2f0bfd16abcfb36c9caf5
X-GitHub-Login: FredeHoey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jan/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ja/jan/package.nix b/pkgs/by-name/ja/jan/package.nix
index 0b42e3ef0163..5659b97d13e1 100644
--- a/pkgs/by-name/ja/jan/package.nix
+++ b/pkgs/by-name/ja/jan/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "Jan";
-  version = "0.6.6";
+  version = "0.6.8";
   src = fetchurl {
-    url = "https://github.com/janhq/jan/releases/download/v${version}/Jan_${version}_amd64.AppImage";
-    hash = "sha256-KTU7jSouFCv4ER6cOzNYQJxRpgGTV5AnLs4i0Ne4GYQ=";
+    url = "https://github.com/menloresearch/jan/releases/download/v${version}/jan_${version}_amd64.AppImage";
+    hash = "sha256-JCG4ONJ4Ym/jMJnPJYYk0b+IYKtmWfrk8JxPy2k73hM=";
   };
 
   appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -23,11 +23,11 @@ appimageTools.wrapType2 {
   '';
 
   meta = {
-    changelog = "https://github.com/janhq/jan/releases/tag/v${version}";
-    description = "Open source alternative to ChatGPT that runs 100% offline on your computer";
-    homepage = "https://github.com/janhq/jan";
+    changelog = "https://github.com/menloresearch/jan/releases/tag/v${version}";
+    description = "Jan is an open source alternative to ChatGPT that runs 100% offline on your computer";
+    homepage = "https://github.com/menloresearch/jan";
     license = lib.licenses.agpl3Plus;
-    mainProgram = "jan";
+    mainProgram = "Jan";
     maintainers = [ ];
     platforms = with lib.systems.inspect; patternLogicalAnd patterns.isLinux patterns.isx86_64;
   };
