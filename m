From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] evtest: 1.35 -> 1.36
Date: Wed, 27 Aug 2025 12:56:38 +0000
Message-ID: <437507.patch.8dc0c7cc7447@nixpkgs.nixlore.dev>
In-Reply-To: <437507@nixpkgs.nixlore.dev>
References: <437507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437507/commits/8dc0c7cc7447dfe6ca01c876ef0dd9a7c5a3caee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evtest/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ev/evtest/package.nix b/pkgs/by-name/ev/evtest/package.nix
index 13a497058048..b69c5a0d423b 100644
--- a/pkgs/by-name/ev/evtest/package.nix
+++ b/pkgs/by-name/ev/evtest/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation rec {
   pname = "evtest";
-  version = "1.35";
+  version = "1.36";
 
   nativeBuildInputs = [
     autoreconfHook
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   src = fetchgit {
     url = "git://anongit.freedesktop.org/${pname}";
     rev = "refs/tags/${pname}-${version}";
-    sha256 = "sha256-xF2dwjTmTOyZ/kmASYWqKfnvqCjw0OmdNKrNMrjNl5g=";
+    sha256 = "sha256-M7AGcHklErfRIOu64+OU397OFuqkAn4dqZxx7sDfklc=";
   };
 
   meta = with lib; {
