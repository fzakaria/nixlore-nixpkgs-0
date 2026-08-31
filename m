From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kingstvis: 3.6.1 -> 3.6.6
Date: Mon, 31 Aug 2026 03:12:47 +0000
Message-ID: <558228.patch.bb2a7c79f004@nixpkgs.nixlore.dev>
In-Reply-To: <558228@nixpkgs.nixlore.dev>
References: <558228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558228/commits/bb2a7c79f004948dc89a5613b96ed9b4288cd51d
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://www.qdkingst.com/vis/ulog/en-US
---
 pkgs/by-name/ki/kingstvis/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 88b81073a628..a157fa05304d 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -20,11 +20,11 @@
 
 buildFHSEnv (finalAttrs: {
   pname = "kingstvis";
-  version = "3.6.1";
+  version = "3.6.6";
 
   src = fetchzip {
     url = "http://res.kingst.site/kfs/KingstVIS_v${finalAttrs.version}.tar.gz";
-    hash = "sha256-eZJ3RZWdmNx/El3Hh5kUf44pIwdvwOEkRysYBgUkS18=";
+    hash = "sha256-41tIOUaPOkyLAowf0M+hnZC6b5wVKVAD/DTjnE7nbOQ=";
   };
 
   targetPkgs = pkgs: [
