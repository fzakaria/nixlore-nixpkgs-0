From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libaacs: 0.11.1 -> 0.12.0
Date: Sat, 18 Jul 2026 02:04:01 +0000
Message-ID: <543100.patch.6c629af382a9@nixpkgs.nixlore.dev>
In-Reply-To: <543100@nixpkgs.nixlore.dev>
References: <543100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543100/commits/6c629af382a9910b7ba5ef75feb1b594d701d9e2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libaacs/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libaacs/package.nix b/pkgs/by-name/li/libaacs/package.nix
index 3f5200e8168c..06b70aebc6e6 100644
--- a/pkgs/by-name/li/libaacs/package.nix
+++ b/pkgs/by-name/li/libaacs/package.nix
@@ -17,11 +17,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libaacs";
-  version = "0.11.1";
+  version = "0.12.0";
 
   src = fetchurl {
     url = "https://get.videolan.org/libaacs/${finalAttrs.version}/libaacs-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-qIqg6+TJinf3rv/ZKrPvZKxUjGuCLoJIqLkmclvqCjk=";
+    sha256 = "sha256-GZZnOp/EXuSjZMZv+oR1Zim/OSPlI0bHNYtxvsuORBk=";
   };
 
   buildInputs = [
