From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] azmq: 1.0.3-unstable-2025-01-19 -> 1.0.3-unstable-2025-11-30
Date: Tue, 02 Dec 2025 08:01:00 +0000
Message-ID: <467050.patch.854caa813ae4@nixpkgs.nixlore.dev>
In-Reply-To: <467050@nixpkgs.nixlore.dev>
References: <467050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467050/commits/854caa813ae4ba0edbf5863bb146415eaa9331a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azmq/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/az/azmq/package.nix b/pkgs/by-name/az/azmq/package.nix
index fc0b61a4979a..6895b41dd769 100644
--- a/pkgs/by-name/az/azmq/package.nix
+++ b/pkgs/by-name/az/azmq/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  boost183,
+  boost,
   cmake,
   ninja,
   zeromq,
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation {
   pname = "azmq";
-  version = "1.0.3-unstable-2025-01-19";
+  version = "1.0.3-unstable-2025-11-30";
 
   src = fetchFromGitHub {
     owner = "zeromq";
     repo = "azmq";
-    rev = "4e8f18bf3ac60f5c8126db61e48927ea19a88195";
-    hash = "sha256-0TYZvQefoW77RXhQ57niXs3Kcz2YHW9cBDNGFU47BBs=";
+    rev = "819b24035cfa5b73081e21f5867445f2344f680d";
+    hash = "sha256-jOdggbO+A0ituGmhdpvvBGGNmudmdVlbUJJzEpXILVE=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    boost183
+    boost
     catch2
     zeromq
   ];
