From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] collada-dom: remove unused pcre-cpp dependency
Date: Sun, 23 Aug 2026 21:32:13 +0000
Message-ID: <555863.patch.569704101be1@nixpkgs.nixlore.dev>
In-Reply-To: <555863@nixpkgs.nixlore.dev>
References: <555863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555863/commits/569704101be14467f4bf75292ce8e3cb191f0236
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/collada-dom/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/collada-dom/package.nix b/pkgs/by-name/co/collada-dom/package.nix
index a2f97441cb32..eaf0854917c0 100644
--- a/pkgs/by-name/co/collada-dom/package.nix
+++ b/pkgs/by-name/co/collada-dom/package.nix
@@ -8,7 +8,6 @@
   libxml2,
   minizip,
   pkg-config,
-  pcre-cpp,
   readline,
   uriparser,
   zlib,
@@ -42,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     libxml2
     minizip
-    pcre-cpp
     readline
     uriparser
     zlib
