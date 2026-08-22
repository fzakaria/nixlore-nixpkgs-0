From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] glabels-qt: Add qrencode as buildInput to enable QR code generation
Date: Sat, 22 Aug 2026 10:58:55 +0000
Message-ID: <555360.patch.cc8c3f1522e3@nixpkgs.nixlore.dev>
In-Reply-To: <555360@nixpkgs.nixlore.dev>
References: <555360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555360/commits/cc8c3f1522e3b8ca17ce68d804caa4fbaa5b3391
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/pull/552372
---
 pkgs/by-name/gl/glabels-qt/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/gl/glabels-qt/package.nix b/pkgs/by-name/gl/glabels-qt/package.nix
index e4e8ad759d7b..af35e75d0106 100644
--- a/pkgs/by-name/gl/glabels-qt/package.nix
+++ b/pkgs/by-name/gl/glabels-qt/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   qt6,
+  qrencode,
 }:
 
 stdenv.mkDerivation {
@@ -22,6 +23,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     qt6.qttools
+    qrencode
   ];
 
   nativeBuildInputs = [
