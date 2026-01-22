From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libatasmart: split dev, bin & doc outputs
Date: Thu, 22 Jan 2026 12:17:20 +0000
Message-ID: <482660.patch.2d5d62f20642@nixpkgs.nixlore.dev>
In-Reply-To: <482660@nixpkgs.nixlore.dev>
References: <482660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482660/commits/2d5d62f20642c36ae0c9ebbdf31cd9378762e472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libatasmart/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libatasmart/package.nix b/pkgs/by-name/li/libatasmart/package.nix
index d0cb107a5262..17f099f12d24 100644
--- a/pkgs/by-name/li/libatasmart/package.nix
+++ b/pkgs/by-name/li/libatasmart/package.nix
@@ -20,6 +20,13 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
 
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+    "doc"
+  ];
+
   meta = {
     homepage = "http://0pointer.de/blog/projects/being-smart.html";
     description = "Library for querying ATA SMART status";
