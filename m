From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libc7zip: 1.10.0 -> 1.11.0
Date: Wed, 09 Dec 2026 16:38:36 +0000
Message-ID: <599914.patch.bb2a9fa7c210@nixpkgs.nixlore.dev>
In-Reply-To: <599914@nixpkgs.nixlore.dev>
References: <599914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599914/commits/bb2a9fa7c210cd24ac46a870d1ccaa294041565a
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/itchio/libc7zip/releases/tag/v1.11.0
---
 pkgs/by-name/li/libc7zip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libc7zip/package.nix b/pkgs/by-name/li/libc7zip/package.nix
index be1a0e4fcfb5..b1a3d564ac09 100644
--- a/pkgs/by-name/li/libc7zip/package.nix
+++ b/pkgs/by-name/li/libc7zip/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libc7zip";
-  version = "1.10.0";
+  version = "1.11.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -18,7 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "itchio";
     repo = "libc7zip";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dh761z1PK+G76r/cn0MV+kW2uaCPpK79jtYJ7fN1IdQ=";
+    hash = "sha256-XDKHYx47XceY0HpjVWZ3pWddsbSgXcVlMQ+vktT2mP0=";
   };
 
   postPatch = ''
