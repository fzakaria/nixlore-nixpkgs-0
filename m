From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libddwaf: 2.2.0 -> 2.2.1
Date: Fri, 20 Nov 2026 22:27:00 +0000
Message-ID: <591041.patch.cc16ed4d1705@nixpkgs.nixlore.dev>
In-Reply-To: <591041@nixpkgs.nixlore.dev>
References: <591041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591041/commits/cc16ed4d17057b2bab30d812c4310f1d238f8cbd
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/DataDog/libddwaf/releases/tag/2.2.1
---
 pkgs/by-name/li/libddwaf/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libddwaf/package.nix b/pkgs/by-name/li/libddwaf/package.nix
index 102563a248b6..7d2bc0053faa 100644
--- a/pkgs/by-name/li/libddwaf/package.nix
+++ b/pkgs/by-name/li/libddwaf/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libddwaf";
-  version = "2.2.0";
+  version = "2.2.1";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "DataDog";
     repo = "libddwaf";
     tag = finalAttrs.version;
-    hash = "sha256-8zFNjHHQvb2C9OKbhhoxX+DizpjzpR14aBnRHrcO1Xs=";
+    hash = "sha256-me+51ra5054nvLv8k8oBIe/Dqo2QsYQ1x8L5en1qk/0=";
   };
 
   nativeBuildInputs = [ cmake ];
