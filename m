From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xercesc: add maintainer evanwporter
Date: Wed, 09 Dec 2026 01:58:14 +0000
Message-ID: <599667.patch.0598b3e4cef8@nixpkgs.nixlore.dev>
In-Reply-To: <599667@nixpkgs.nixlore.dev>
References: <599667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599667/commits/0598b3e4cef8bc3cb1cbbb42402db3d3a390af58
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xercesc/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xe/xercesc/package.nix b/pkgs/by-name/xe/xercesc/package.nix
index f0236fb74455..2cab2f2015cf 100644
--- a/pkgs/by-name/xe/xercesc/package.nix
+++ b/pkgs/by-name/xe/xercesc/package.nix
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://xerces.apache.org/xerces-c/";
     description = "Validating XML parser written in a portable subset of C++";
+    maintainers = with lib.maintainers; [ evanwporter ];
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
