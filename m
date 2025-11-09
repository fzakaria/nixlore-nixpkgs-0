From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unordered_dense: minor fixes
Date: Sun, 09 Nov 2025 23:09:48 +0000
Message-ID: <460184.patch.f54d1299f0e5@nixpkgs.nixlore.dev>
In-Reply-To: <460184@nixpkgs.nixlore.dev>
References: <460184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460184/commits/f54d1299f0e581ebe6623c8775929aead6f01a15
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/un/unordered_dense/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/un/unordered_dense/package.nix b/pkgs/by-name/un/unordered_dense/package.nix
index ca4bf94d089a..7f541678efa6 100644
--- a/pkgs/by-name/un/unordered_dense/package.nix
+++ b/pkgs/by-name/un/unordered_dense/package.nix
@@ -3,10 +3,9 @@
   lib,
   fetchFromGitHub,
   cmake,
-  ninja,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  pname = "unordered-dense";
+  pname = "unordered_dense";
   version = "4.8.1";
 
   src = fetchFromGitHub {
@@ -16,10 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-JdPlyShWnAcdgixDHRaroFg7YWdPtD4Nl1PmpcQ1SAk=";
   };
 
-  nativeBuildInputs = [
-    cmake
-    ninja
-  ];
+  nativeBuildInputs = [ cmake ];
 
   meta = {
     description = "Fast & densely stored hashmap and hashset based on robin-hood backward shift deletion";
