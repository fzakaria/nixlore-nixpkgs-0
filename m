From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmpk: 0.9.2 -> 0.9.3
Date: Sat, 07 Nov 2026 00:43:25 +0000
Message-ID: <584218.patch.8ffe21bf5202@nixpkgs.nixlore.dev>
In-Reply-To: <584218@nixpkgs.nixlore.dev>
References: <584218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584218/commits/8ffe21bf52023727b87bd7fd9aa08e5b98503ca8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmpk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vm/vmpk/package.nix b/pkgs/by-name/vm/vmpk/package.nix
index 89808a6a2d53..48a5cac37bbc 100644
--- a/pkgs/by-name/vm/vmpk/package.nix
+++ b/pkgs/by-name/vm/vmpk/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vmpk";
-  version = "0.9.2";
+  version = "0.9.3";
 
   src = fetchurl {
     url = "mirror://sourceforge/vmpk/${finalAttrs.version}/vmpk-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-FUVI6Ioe4zmQa84pqGlw/my2Rw8fpMcZi9bZu/gzIGA=";
+    hash = "sha256-5T17gsIyw5SSjPzhnkRzsrnTqLQblKQoY77VWqGRVNs=";
   };
 
   nativeBuildInputs = [
