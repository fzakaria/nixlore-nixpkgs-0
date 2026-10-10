From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigen: 2.2.3 -> 2.3.0
Date: Sat, 10 Oct 2026 01:17:40 +0000
Message-ID: <572306.patch.4d13cd6219bc@nixpkgs.nixlore.dev>
In-Reply-To: <572306@nixpkgs.nixlore.dev>
References: <572306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572306/commits/4d13cd6219bc80fd48a300c980944d22586028f3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigen/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/antigen/package.nix b/pkgs/by-name/an/antigen/package.nix
index 4082d2a20e65..e8a4b40e0ffd 100644
--- a/pkgs/by-name/an/antigen/package.nix
+++ b/pkgs/by-name/an/antigen/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "2.2.3";
+  version = "2.3.0";
   pname = "antigen";
 
   src = fetchurl {
     url = "https://github.com/zsh-users/antigen/releases/download/v${finalAttrs.version}/antigen.zsh";
-    sha256 = "1bmp3qf14509swpxin4j9f98n05pdilzapjm0jdzbv0dy3hn20ix";
+    sha256 = "sha256-D04yaQ517Cg52s/C9jRHoqH+gHZ/JKEhD6MY/yrlA14=";
   };
 
   strictDeps = true;
