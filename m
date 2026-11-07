From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelli-shell: add missing dependency on aws-lc
Date: Sat, 07 Nov 2026 18:27:54 +0000
Message-ID: <584630.patch.f1f1c4990c51@nixpkgs.nixlore.dev>
In-Reply-To: <584630@nixpkgs.nixlore.dev>
References: <584630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584630/commits/f1f1c4990c5184e418c789490acd489ae3ad01ab
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelli-shell/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/in/intelli-shell/package.nix b/pkgs/by-name/in/intelli-shell/package.nix
index 9c4c137992fa..5d451fa16141 100644
--- a/pkgs/by-name/in/intelli-shell/package.nix
+++ b/pkgs/by-name/in/intelli-shell/package.nix
@@ -7,6 +7,7 @@
   openssl,
   sqlite,
   zlib,
+  aws-lc,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -36,6 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     sqlite
     zlib
+    aws-lc
   ];
 
   env = {
