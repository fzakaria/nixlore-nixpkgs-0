From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jocalsend: use system aws-lc
Date: Mon, 09 Nov 2026 15:58:12 +0000
Message-ID: <585542.patch.2beb38ed005c@nixpkgs.nixlore.dev>
In-Reply-To: <585542@nixpkgs.nixlore.dev>
References: <585542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585542/commits/2beb38ed005c4c5c90c2992a905b46c73c82c13d
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jocalsend/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/jo/jocalsend/package.nix b/pkgs/by-name/jo/jocalsend/package.nix
index ff99d535f161..d50e8c26a263 100644
--- a/pkgs/by-name/jo/jocalsend/package.nix
+++ b/pkgs/by-name/jo/jocalsend/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitea,
   rustPlatform,
   pkg-config,
+  aws-lc,
   openssl,
   nix-update-script,
 }:
@@ -28,6 +29,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     openssl
   ];
 
