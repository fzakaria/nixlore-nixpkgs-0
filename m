From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnuapl: 1.9 -> 2.0
Date: Tue, 17 Mar 2026 00:38:33 +0000
Message-ID: <500571.patch.46e5743ba0ce@nixpkgs.nixlore.dev>
In-Reply-To: <500571@nixpkgs.nixlore.dev>
References: <500571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500571/commits/46e5743ba0ceac202d8871db58ca07b1dbcf4728
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnuapl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuapl/package.nix b/pkgs/by-name/gn/gnuapl/package.nix
index c20c30510bdf..e010cb8ccdf8 100644
--- a/pkgs/by-name/gn/gnuapl/package.nix
+++ b/pkgs/by-name/gn/gnuapl/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gnu-apl";
-  version = "1.9";
+  version = "2.0";
 
   src = fetchurl {
     url = "mirror://gnu/apl/apl-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-KRhn8bGTdpOrtXvn2aN2GLA3bj4nCVdIVKe75Suyjrg=";
+    sha256 = "sha256-PKfKa1imVBYyXMozvdkvoBBsxN5sMC+oIosnYD9P8ug=";
   };
 
   buildInputs = [
