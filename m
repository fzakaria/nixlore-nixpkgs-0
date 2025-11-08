From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] calibre: 8.13.0 -> 8.14.0
Date: Sat, 08 Nov 2025 11:15:49 +0000
Message-ID: <459715.patch.60e4eb5bdfd3@nixpkgs.nixlore.dev>
In-Reply-To: <459715@nixpkgs.nixlore.dev>
References: <459715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459715/commits/60e4eb5bdfd362a16508b4fb6ad73d848c2823e9
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-64486
https://github.com/kovidgoyal/calibre/security/advisories/GHSA-hpwq-c98h-xp8g

https://github.com/kovidgoyal/calibre/blob/v8.14.0/Changelog.txt
---
 pkgs/by-name/ca/calibre/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 157633ae5fa7..9e8cbc4d67d6 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -38,11 +38,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "8.13.0";
+  version = "8.14.0";
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-31CFoVkXXks1NdePNOvFklfJFT36kmLL4vsgDnTaXyQ=";
+    hash = "sha256-97kkjzjbrdmiWpNaz9nSt6BbgVvczsxunLrKVJvqxVQ=";
   };
 
   patches =
