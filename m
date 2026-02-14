From: "Bakhtiyar Neyman" <bakhtiyarneyman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ndpi: 4.10 -> 5.0
Date: Sat, 14 Feb 2026 09:45:31 +0000
Message-ID: <490337.patch.3c056a558c80@nixpkgs.nixlore.dev>
In-Reply-To: <490337@nixpkgs.nixlore.dev>
References: <490337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490337/commits/3c056a558c804bb3ab3f47a42bcb7c7e119bd9b4
X-GitHub-Login: bakhtiyarneyman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ntop/nDPI/blob/5.0/CHANGELOG.md
---
 pkgs/by-name/nd/ndpi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/nd/ndpi/package.nix b/pkgs/by-name/nd/ndpi/package.nix
index 7f10b1436dc3..4d463c63684d 100644
--- a/pkgs/by-name/nd/ndpi/package.nix
+++ b/pkgs/by-name/nd/ndpi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ndpi";
-  version = "4.10";
+  version = "5.0";
 
   src = fetchFromGitHub {
     owner = "ntop";
     repo = "nDPI";
     tag = finalAttrs.version;
-    hash = "sha256-iXqvDMJsOXcg9YkqKFgInLLfH6j/HEp4bEaIl6dpVtc=";
+    hash = "sha256-Elnj6qDuT8UWDxmasiHOt5DxC7GcH5zgrp3J3LYcl0c=";
   };
 
   nativeBuildInputs = [
