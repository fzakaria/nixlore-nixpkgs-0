From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libewf: add lib, dev & man outputs
Date: Wed, 21 Jan 2026 11:37:55 +0000
Message-ID: <482257.patch.d4d6af7c7852@nixpkgs.nixlore.dev>
In-Reply-To: <482257@nixpkgs.nixlore.dev>
References: <482257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482257/commits/d4d6af7c78524e641c03604d061a8d50bd80e725
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libewf/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libewf/package.nix b/pkgs/by-name/li/libewf/package.nix
index ad4398490d51..b950831600d2 100644
--- a/pkgs/by-name/li/libewf/package.nix
+++ b/pkgs/by-name/li/libewf/package.nix
@@ -31,6 +31,13 @@ stdenv.mkDerivation rec {
     "ac_cv_openssl_xts_duplicate_keys=yes"
   ];
 
+  outputs = [
+    "out"
+    "lib"
+    "dev"
+    "man"
+  ];
+
   meta = {
     description = "Library for support of the Expert Witness Compression Format";
     homepage = "https://sourceforge.net/projects/libewf/";
