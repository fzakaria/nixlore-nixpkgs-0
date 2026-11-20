From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libffcall: 2.5 -> 2.6
Date: Fri, 20 Nov 2026 15:34:11 +0000
Message-ID: <590891.patch.686a2bbb1f4f@nixpkgs.nixlore.dev>
In-Reply-To: <590891@nixpkgs.nixlore.dev>
References: <590891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590891/commits/686a2bbb1f4f44a2c72969aab5b4fd601c2004da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libffcall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libffcall/package.nix b/pkgs/by-name/li/libffcall/package.nix
index 308b8691d04d..74cb2c47fe96 100644
--- a/pkgs/by-name/li/libffcall/package.nix
+++ b/pkgs/by-name/li/libffcall/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libffcall";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchurl {
     url = "mirror://gnu/libffcall/libffcall-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-f0IglrQEmLE4kJOVWCXxQbtn7WAUJJ2IQAlGPceEaHk=";
+    sha256 = "sha256-fjlR1kKhiEra9/FcYN8b+PveaG2qn6ad8aUURxuM/zk=";
   };
 
   enableParallelBuilding = false;
