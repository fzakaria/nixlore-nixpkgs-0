From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] abduco: split man output
Date: Wed, 28 Jan 2026 16:48:40 +0000
Message-ID: <484782.patch.62776b29486d@nixpkgs.nixlore.dev>
In-Reply-To: <484782@nixpkgs.nixlore.dev>
References: <484782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484782/commits/62776b29486d7edf236131748cdbe4de5a5bfcdf
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ab/abduco/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ab/abduco/package.nix b/pkgs/by-name/ab/abduco/package.nix
index 6410c8d10919..51099f2aa197 100644
--- a/pkgs/by-name/ab/abduco/package.nix
+++ b/pkgs/by-name/ab/abduco/package.nix
@@ -29,6 +29,11 @@ stdenv.mkDerivation {
 
   installFlags = [ "install-completion" ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   patches = [
     # https://github.com/martanne/abduco/pull/22
     (fetchpatch {
