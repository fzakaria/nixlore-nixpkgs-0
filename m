From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libtool: 2.5.4 -> 2.6.2
Date: Wed, 22 Jul 2026 21:37:55 +0000
Message-ID: <544696.patch.e7fc5f592978@nixpkgs.nixlore.dev>
In-Reply-To: <544696@nixpkgs.nixlore.dev>
References: <544696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544696/commits/e7fc5f592978ec4cdc98ef5198c40693aa8844ab
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://lists.gnu.org/archive/html/info-gnu/2026-07/msg00003.html
---
 pkgs/development/tools/misc/libtool/libtool2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/libtool/libtool2.nix b/pkgs/development/tools/misc/libtool/libtool2.nix
index f087e49b13a8..43bc3f4e4852 100644
--- a/pkgs/development/tools/misc/libtool/libtool2.nix
+++ b/pkgs/development/tools/misc/libtool/libtool2.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libtool";
-  version = "2.5.4";
+  version = "2.6.2";
 
   src = fetchurl {
     url = "mirror://gnu/libtool/${pname}-${version}.tar.gz";
-    sha256 = "sha256-2o67LOTc9GuQCY2vliz/po9LT2LqYPeY0O8Skp7eat8=";
+    hash = "sha256-JK2zqprgNccPq6NEr1fXMhXriSgQRa9sfM0wd1H4sL8=";
   };
 
   outputs = [
