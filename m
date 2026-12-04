From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] shadow: add meta.changelog
Date: Fri, 04 Dec 2026 11:45:08 +0000
Message-ID: <597473.patch.ae80dfa63038@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/ae80dfa6303888fe45ca726ca6f3462a9a82bd6d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114508.EXbGsnTIgjK-SZxNwlRXYU7yFQFeDIDWjokF7JpsOXs@z>

(cherry picked from commit 07023d50fc4b8590d87ccf0942713ec0eb835a1a)
---
 pkgs/by-name/sh/shadow/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
index 135c7d5c0f9c..a8fba8b7e63a 100644
--- a/pkgs/by-name/sh/shadow/package.nix
+++ b/pkgs/by-name/sh/shadow/package.nix
@@ -134,6 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://github.com/shadow-maint/shadow";
+    changelog = "https://github.com/shadow-maint/shadow/releases/tag/${finalAttrs.src.tag}";
     description = "Suite containing authentication-related tools such as passwd and su";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ mdaniels5757 ];
