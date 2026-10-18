From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: 9.13.1 -> 9.14.0
Date: Sun, 18 Oct 2026 00:04:52 +0000
Message-ID: <575443.patch.a8d46aba5c15@nixpkgs.nixlore.dev>
In-Reply-To: <575443@nixpkgs.nixlore.dev>
References: <575443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575443/commits/a8d46aba5c15fc18298c53a51d11e0593f83abce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index 89ace3f948f4..d46ddb82770e 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saga";
-  version = "9.13.1";
+  version = "9.14.0";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-uXqtayum63RpYMHV7Y0sNDGEdhmCyZehrCUb5tnUfDY=";
+    hash = "sha256-jkRO9jxixT46Hb+I1QqUqtYG9tG/1sffE4bjPtIwU5w=";
   };
 
   sourceRoot = "saga-${finalAttrs.version}/saga-gis";
