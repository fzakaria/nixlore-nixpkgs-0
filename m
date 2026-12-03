From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/16] gliden64: 0-unstable-2026-01-25 -> 0-unstable-2026-10-11
Date: Thu, 03 Dec 2026 17:16:59 +0000
Message-ID: <597118.patch.30cf0d996b5c@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/30cf0d996b5cdd77e368fd4af01f1e1d9382eb36
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gl/gliden64/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gliden64/package.nix b/pkgs/by-name/gl/gliden64/package.nix
index 564a632daafd..d6b3ae12494f 100644
--- a/pkgs/by-name/gl/gliden64/package.nix
+++ b/pkgs/by-name/gl/gliden64/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gliden64";
-  version = "0-unstable-2026-01-25";
+  version = "0-unstable-2026-10-11";
 
   src = fetchFromGitHub {
     owner = "gonetz";
     repo = "GLideN64";
-    rev = "c8ef81c7d9aede9f67f6ed3d3426c90541f9f13e";
-    hash = "sha256-UQ2sS45sj2v45EZpOtsKXperE8Nf//qtYTYceGaqT5k=";
+    rev = "a04081ad6a966a9413bea63a55f502e0dc98bb18";
+    hash = "sha256-LrXbigyLBS/8G7KAFFw/nWvVfusuayLfHV8OqAO6qvw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src";
