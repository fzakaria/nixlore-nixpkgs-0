From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaghettikart: 0.9.9.1-unstable-2025-12-23 -> 1.0.0
Date: Sun, 22 Mar 2026 16:38:17 +0000
Message-ID: <502243.patch.c541aa54f2b3@nixpkgs.nixlore.dev>
In-Reply-To: <502243@nixpkgs.nixlore.dev>
References: <502243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502243/commits/c541aa54f2b3152c15dd6b75bcca0856ef37b66b
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spaghettikart/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/spaghettikart/package.nix b/pkgs/by-name/sp/spaghettikart/package.nix
index b65b5372f7f5..0d8068583ed5 100644
--- a/pkgs/by-name/sp/spaghettikart/package.nix
+++ b/pkgs/by-name/sp/spaghettikart/package.nix
@@ -124,13 +124,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "spaghettikart";
-  version = "0.9.9.1-unstable-2025-12-23";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "HarbourMasters";
     repo = "SpaghettiKart";
-    rev = "b0582b5c32914a815fe6a2ffc41f3eb9c24a3a2b";
-    hash = "sha256-TTsW49jo8yNxuL5GFStiQRWOBw/X8Pt2hMKmDZPpEVI=";
+    tag = finalAttrs.version;
+    hash = "sha256-XEsOtt2Xg/HyYw07YGXTIBOCtIDbh3hmaBEQpbFVFYc=";
     fetchSubmodules = true;
     deepClone = true;
     postFetch = ''
@@ -279,7 +279,6 @@ stdenv.mkDerivation (finalAttrs: {
       icon = "spaghettikart";
       exec = "Spaghettify";
       comment = finalAttrs.meta.description;
-      genericName = "spaghettikart";
       desktopName = "spaghettikart";
       categories = [ "Game" ];
     })
