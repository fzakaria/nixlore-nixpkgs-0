From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] judy: add dev & man outputs
Date: Wed, 21 Jan 2026 11:23:55 +0000
Message-ID: <482252.patch.0134140d9ece@nixpkgs.nixlore.dev>
In-Reply-To: <482252@nixpkgs.nixlore.dev>
References: <482252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482252/commits/0134140d9ece311affc2e3ff35404cf07e7c3c6e
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/judy/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ju/judy/package.nix b/pkgs/by-name/ju/judy/package.nix
index df3e01552303..31d024917459 100644
--- a/pkgs/by-name/ju/judy/package.nix
+++ b/pkgs/by-name/ju/judy/package.nix
@@ -29,6 +29,12 @@ stdenv.mkDerivation rec {
   # Let's wait for the upstream fix similar to https://sourceforge.net/p/judy/patches/4/
   enableParallelBuilding = false;
 
+  outputs = [
+    "out"
+    "man"
+    "dev"
+  ];
+
   meta = {
     homepage = "https://judy.sourceforge.net/";
     license = lib.licenses.lgpl21Plus;
