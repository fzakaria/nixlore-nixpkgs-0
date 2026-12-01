From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] secretive: 3.0.4 -> 4.0.0
Date: Tue, 01 Dec 2026 17:45:53 +0000
Message-ID: <596199.patch.d3095a2adcc9@nixpkgs.nixlore.dev>
In-Reply-To: <596199@nixpkgs.nixlore.dev>
References: <596199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596199/commits/d3095a2adcc9d7804a31081a4addcd0a78d201e9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/se/secretive/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/secretive/package.nix b/pkgs/by-name/se/secretive/package.nix
index 6c399881f2a3..da964b432812 100644
--- a/pkgs/by-name/se/secretive/package.nix
+++ b/pkgs/by-name/se/secretive/package.nix
@@ -6,11 +6,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "secretive";
-  version = "3.0.4";
+  version = "4.0.0";
 
   src = fetchzip {
     url = "https://github.com/maxgoedjen/secretive/releases/download/v${finalAttrs.version}/Secretive.zip";
-    hash = "sha256-dZqcYnEHaeUN92lYIlGcv3qXPEIKY5z1LLJiSyeY2BM=";
+    hash = "sha256-AP/ubwV9h/9EYj7J6psSUAkzBjee3QB3a4/7hv7nWYk=";
     stripRoot = false;
   };
 
