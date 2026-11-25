From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bbedit: 16.1 -> 16.1.1
Date: Wed, 25 Nov 2026 04:22:44 +0000
Message-ID: <592814.patch.6f0b2593cb99@nixpkgs.nixlore.dev>
In-Reply-To: <592814@nixpkgs.nixlore.dev>
References: <592814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592814/commits/6f0b2593cb9958eea8ca961fdf6d87663c1e1bda
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbedit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
index ed1faf458742..81481a97a02a 100644
--- a/pkgs/by-name/bb/bbedit/package.nix
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "bbedit";
-  version = "16.1";
+  version = "16.1.1";
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/BBSW-download/BBEdit_${finalAttrs.version}.dmg";
-    hash = "sha256-jR3ju3eMcUSdxTs4yOGqtlh5UXXnc5U/GtzknfRxbcQ=";
+    hash = "sha256-rdiS2Bkdo6sTRRKj4ZnJDYLwf0ZeyemCzS9R8iWiqKg=";
   };
 
   sourceRoot = ".";
