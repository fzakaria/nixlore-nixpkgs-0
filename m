From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] grafx2: prepare for structuredAttrs
Date: Fri, 19 Dec 2025 16:11:02 +0000
Message-ID: <472437.patch.4fb838337c63@nixpkgs.nixlore.dev>
In-Reply-To: <472437@nixpkgs.nixlore.dev>
References: <472437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472437/commits/4fb838337c63decee4eac9c89e2ee97cb7f26bdb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafx2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gr/grafx2/package.nix b/pkgs/by-name/gr/grafx2/package.nix
index 8820a3d8a32a..9574fd771c43 100644
--- a/pkgs/by-name/gr/grafx2/package.nix
+++ b/pkgs/by-name/gr/grafx2/package.nix
@@ -52,9 +52,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = false; # Why??
 
-  makeFlags = [ "-C src" ];
+  makeFlags = [ "--directory=src" ];
   installFlags = [
-    "-C src"
+    "--directory=src"
     "PREFIX=$(out)"
   ];
 
