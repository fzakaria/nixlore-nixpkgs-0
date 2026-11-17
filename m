From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedbackd: 0.8.10 -> 0.8.11
Date: Tue, 17 Nov 2026 10:05:18 +0000
Message-ID: <589438.patch.29a4c730f871@nixpkgs.nixlore.dev>
In-Reply-To: <589438@nixpkgs.nixlore.dev>
References: <589438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589438/commits/29a4c730f8719f3a395f1542fa9b81a79f50682d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feedbackd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
index de56edf47c12..d169fb13323e 100644
--- a/pkgs/by-name/fe/feedbackd/package.nix
+++ b/pkgs/by-name/fe/feedbackd/package.nix
@@ -28,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "feedbackd";
-  version = "0.8.10";
+  version = "0.8.11";
 
   outputs = [
     "out"
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "feedbackd";
     repo = "feedbackd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PvLWeHi+fC3iLkhSHhhj9jbTo25ewu6MPfwmtjexbLs=";
+    hash = "sha256-L6GCrokPLdempXV4qPaeo2hBGS6Xy8pCLidfviTz3bI=";
   };
 
   postPatch = ''
