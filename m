From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fuse-emulator: 1.10.1 -> 1.10.2
Date: Thu, 10 Dec 2026 10:40:23 +0000
Message-ID: <600278.patch.d7ddd14f08de@nixpkgs.nixlore.dev>
In-Reply-To: <600278@nixpkgs.nixlore.dev>
References: <600278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600278/commits/d7ddd14f08de37783067851d6dd3c94f87b58e95
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/fu/fuse-emulator/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index 10ec959fe415..bbedbcd6fd3e 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -17,14 +17,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fuse-emulator";
-  version = "1.10.1";
+  version = "1.10.2";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "mirror://sourceforge/fuse-emulator/fuse-${finalAttrs.version}.tar.gz";
-    hash = "sha256-9XzTDxW6xvt6hzsO5AbrABRhdpH2ZcqgHQAWJLSVPpc=";
+    hash = "sha256-b0bqVK940LqvhsXCcjjYutmOW/G0um8xowcuMu+bQp8=";
   };
 
   nativeBuildInputs = [
