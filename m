From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdsk: 1.5.21 -> 1.5.22
Date: Wed, 13 Aug 2025 00:49:49 +0000
Message-ID: <433245.patch.a8d930d242e7@nixpkgs.nixlore.dev>
In-Reply-To: <433245@nixpkgs.nixlore.dev>
References: <433245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433245/commits/a8d930d242e74de5d87f4242054a7af533c47b27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libdsk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libdsk/package.nix b/pkgs/by-name/li/libdsk/package.nix
index 4fd1a7391b86..4323a8c4601e 100644
--- a/pkgs/by-name/li/libdsk/package.nix
+++ b/pkgs/by-name/li/libdsk/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libdsk";
-  version = "1.5.21";
+  version = "1.5.22";
 
   src = fetchurl {
     url = "https://www.seasip.info/Unix/LibDsk/${pname}-${version}.tar.gz";
-    sha256 = "sha256-uDRwFS2oF1k/m4biJvkxq+cacB1QlefM0T5bC2h1dd4=";
+    sha256 = "sha256-gQ+AC8x2ZfTBs14ZquyzXzcptxKtHYBxBQWbS9sc8Ek=";
   };
 
   meta = with lib; {
