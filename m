From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alac: 0.0.7-unstable-2024-10-16 -> 0.0.7-unstable-2026-04-10
Date: Wed, 15 Apr 2026 06:47:19 +0000
Message-ID: <510199.patch.77341391de8f@nixpkgs.nixlore.dev>
In-Reply-To: <510199@nixpkgs.nixlore.dev>
References: <510199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510199/commits/77341391de8fc5d4e9d1e74b1ba99d1162017563
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alac/package.nix b/pkgs/by-name/al/alac/package.nix
index e46b5443477c..bb2d20b84405 100644
--- a/pkgs/by-name/al/alac/package.nix
+++ b/pkgs/by-name/al/alac/package.nix
@@ -8,7 +8,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "alac";
-  version = "0.0.7-unstable-2024-10-16";
+  version = "0.0.7-unstable-2026-04-10";
 
   outputs = [
     "out"
@@ -18,8 +18,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mikebrady";
     repo = "alac";
-    rev = "1832544d27d01335d823d639b176d1cae25ecfd4";
-    hash = "sha256-xRWDeqyJ/BEaSWVlDXgaKIKJuBwM8kJDIATVTVaMn2k=";
+    rev = "5d8c5db0dfcadd5872f28e665cf4f4303447352a";
+    hash = "sha256-Wb6I5YHGvBVjVgOutICbRKH96odR3ZgmNS6HQedVahk=";
   };
 
   nativeBuildInputs = [
