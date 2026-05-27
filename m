From: "Alexandre Badez" <alexandre@badez.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] google-cloud-sdk.python: 3.12 -> 3.14
Date: Wed, 27 May 2026 14:47:14 +0000
Message-ID: <524872.patch.acf89eee2f37@nixpkgs.nixlore.dev>
In-Reply-To: <524872@nixpkgs.nixlore.dev>
References: <524872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524872/commits/acf89eee2f37b4ded168f539c580b5948e7b8b8d
X-GitHub-Login: Djabx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-cloud-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/google-cloud-sdk/package.nix b/pkgs/by-name/go/google-cloud-sdk/package.nix
index d72d60a32fbe..bc652693d570 100644
--- a/pkgs/by-name/go/google-cloud-sdk/package.nix
+++ b/pkgs/by-name/go/google-cloud-sdk/package.nix
@@ -13,7 +13,7 @@
   lib,
   fetchurl,
   makeWrapper,
-  python312,
+  python314,
   openssl,
   jq,
   callPackage,
@@ -25,7 +25,7 @@
 }:
 
 let
-  python3 = python312;
+  python3 = python314;
 
   pythonEnv = python3.withPackages (
     p:
