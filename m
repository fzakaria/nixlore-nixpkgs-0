From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] parla: 0.10.10 -> 0.12.0
Date: Thu, 10 Dec 2026 20:11:50 +0000
Message-ID: <600482.patch.ed956eed2524@nixpkgs.nixlore.dev>
In-Reply-To: <600482@nixpkgs.nixlore.dev>
References: <600482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600482/commits/ed956eed2524d44e8c717e2d6c7a7ab08a69b9bc
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/trufae/parla/compare/0.10.10...0.12.0

Changelog: https://github.com/trufae/parla/releases/tag/0.12.0
---
 pkgs/by-name/pa/parla/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/parla/package.nix b/pkgs/by-name/pa/parla/package.nix
index 5a6440b8915d..d46fd6165e9a 100644
--- a/pkgs/by-name/pa/parla/package.nix
+++ b/pkgs/by-name/pa/parla/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "parla";
-  version = "0.10.10";
+  version = "0.12.0";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "trufae";
     repo = "parla";
     tag = finalAttrs.version;
-    hash = "sha256-+7NWucxV00bcdDMAsiOUM74ALYyICFD+7dArDdmhdxc=";
+    hash = "sha256-n4T+roz+vNfY0yP/xBQkmq2M9xJQsYvkFdzkGUoh0Tg=";
   };
 
   nativeBuildInputs = [
