From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vmpk: 0.9.1 -> 0.9.2
Date: Wed, 07 Jan 2026 00:40:47 +0000
Message-ID: <477602.patch.aa18b9f38981@nixpkgs.nixlore.dev>
In-Reply-To: <477602@nixpkgs.nixlore.dev>
References: <477602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477602/commits/aa18b9f38981805562bee72b6554fc60639e1c1e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vm/vmpk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vm/vmpk/package.nix b/pkgs/by-name/vm/vmpk/package.nix
index 77d8427c0bf7..4cfc4f4536be 100644
--- a/pkgs/by-name/vm/vmpk/package.nix
+++ b/pkgs/by-name/vm/vmpk/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "vmpk";
-  version = "0.9.1";
+  version = "0.9.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/${pname}/${version}/${pname}-${version}.tar.bz2";
-    hash = "sha256-O/uIg1Wq6Hwt7J5AkoXQshBhrKrQdfVTbb8qr7ttSNw=";
+    hash = "sha256-FUVI6Ioe4zmQa84pqGlw/my2Rw8fpMcZi9bZu/gzIGA=";
   };
 
   nativeBuildInputs = [
