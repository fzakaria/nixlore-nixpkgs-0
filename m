From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] routino: 3.4.4 -> 3.5
Date: Sun, 22 Nov 2026 01:36:10 +0000
Message-ID: <591554.patch.68083f4fb3b4@nixpkgs.nixlore.dev>
In-Reply-To: <591554@nixpkgs.nixlore.dev>
References: <591554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591554/commits/68083f4fb3b4e93722a5c90c15a2d17f5657f9e9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: http://routino.org/software/NEWS.txt
---
 pkgs/by-name/ro/routino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/routino/package.nix b/pkgs/by-name/ro/routino/package.nix
index 39745a1503fa..0131b52b5569 100644
--- a/pkgs/by-name/ro/routino/package.nix
+++ b/pkgs/by-name/ro/routino/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "routino";
-  version = "3.4.4";
+  version = "3.5";
 
   src = fetchurl {
     url = "https://routino.org/download/routino-${finalAttrs.version}.tgz";
-    hash = "sha256-pwF/8EMT+k+1O5ld5Q/to56l54Z7tAo/nIhhh69wKDA=";
+    hash = "sha256-a1jElz2hP2yEQ/qycc7WmgKR0XgAAn7tevAr18rAHBk=";
   };
 
   patchFlags = [ "-p0" ];
