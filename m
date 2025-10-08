From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libopenglrecorder: fix for CMake v4
Date: Wed, 08 Oct 2025 12:06:00 +0000
Message-ID: <449888.patch.b1e0bb3731f2@nixpkgs.nixlore.dev>
In-Reply-To: <449888@nixpkgs.nixlore.dev>
References: <449888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449888/commits/b1e0bb3731f2cc989d7454d9dacbba4571d2c35a
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ref: https://github.com/Benau/libopenglrecorder/pull/14
---
 pkgs/by-name/li/libopenglrecorder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libopenglrecorder/package.nix b/pkgs/by-name/li/libopenglrecorder/package.nix
index cf9cd8cd224e..8afc4ee2f0b9 100644
--- a/pkgs/by-name/li/libopenglrecorder/package.nix
+++ b/pkgs/by-name/li/libopenglrecorder/package.nix
@@ -14,13 +14,13 @@
 
 stdenv.mkDerivation {
   pname = "libopenglrecorder";
-  version = "unstable-2020-08-13";
+  version = "0.1.0-unstable-2025-10-07";
 
   src = fetchFromGitHub {
     owner = "Benau";
     repo = "libopenglrecorder";
-    rev = "c1b81ce26e62fae1aaa086b5cd337cb12361ea3d";
-    sha256 = "13s2d7qs8z4w0gb3hx03n97xmwl07d4s473m4gw90qcvmz217kiz";
+    rev = "6101627e9952ec1a835dad38475f281878526052";
+    hash = "sha256-GTwj0StGvcxEH9JX5W1H+eUj8c6mankGuil+QqCv8QM=";
   };
 
   nativeBuildInputs = [
