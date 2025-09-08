From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] snapcast: 0.30.0 -> 0.32.3
Date: Mon, 08 Sep 2025 16:21:41 +0000
Message-ID: <441245.patch.b0f63e9173f8@nixpkgs.nixlore.dev>
In-Reply-To: <441245@nixpkgs.nixlore.dev>
References: <441245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441245/commits/b0f63e9173f873a9f7d458154eb86eb27d8082d2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/badaix/snapcast/releases/tag/v0.31.0
https://github.com/badaix/snapcast/releases/tag/v0.32.0
https://github.com/badaix/snapcast/releases/tag/v0.32.1
https://github.com/badaix/snapcast/releases/tag/v0.32.2
https://github.com/badaix/snapcast/releases/tag/v0.32.3
---
 pkgs/applications/audio/snapcast/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/audio/snapcast/default.nix b/pkgs/applications/audio/snapcast/default.nix
index 9ba36c4b6b5a..67733286cc53 100644
--- a/pkgs/applications/audio/snapcast/default.nix
+++ b/pkgs/applications/audio/snapcast/default.nix
@@ -8,6 +8,7 @@
   asio,
   avahi,
   boost,
+  expat,
   flac,
   libogg,
   libvorbis,
@@ -23,13 +24,13 @@
 
 stdenv.mkDerivation rec {
   pname = "snapcast";
-  version = "0.30.0";
+  version = "0.32.3";
 
   src = fetchFromGitHub {
     owner = "badaix";
     repo = "snapcast";
     rev = "v${version}";
-    hash = "sha256-EJgpZz4PnXfge0rkVH1F7cah+i9AvDJVSUVqL7qChDM=";
+    hash = "sha256-pGON2Nh7GgcGvMUNI3nWstm5Q9R+VW9eEi4IE6KkFBo=";
   };
 
   nativeBuildInputs = [
@@ -42,6 +43,7 @@ stdenv.mkDerivation rec {
     boost
     asio
     avahi
+    expat
     flac
     libogg
     libvorbis
