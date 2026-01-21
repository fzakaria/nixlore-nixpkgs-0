From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libcpuid: add dev output
Date: Wed, 21 Jan 2026 11:07:16 +0000
Message-ID: <482246.patch.a8bf33039daa@nixpkgs.nixlore.dev>
In-Reply-To: <482246@nixpkgs.nixlore.dev>
References: <482246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482246/commits/a8bf33039daa205d69dad0bfb79f635c2b5540b5
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libcpuid/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/li/libcpuid/package.nix b/pkgs/by-name/li/libcpuid/package.nix
index 68402de9a104..65594be60476 100644
--- a/pkgs/by-name/li/libcpuid/package.nix
+++ b/pkgs/by-name/li/libcpuid/package.nix
@@ -18,6 +18,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
+  outputs = [
+    "out"
+    "dev"
+  ];
+
   meta = {
     homepage = "https://libcpuid.sourceforge.net/";
     description = "Small C library for x86 CPU detection and feature extraction";
