From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] saga: 9.14.0 -> 9.14.2
Date: Fri, 30 Oct 2026 10:31:02 +0000
Message-ID: <580915.patch.c3fa12e5a414@nixpkgs.nixlore.dev>
In-Reply-To: <580915@nixpkgs.nixlore.dev>
References: <580915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580915/commits/c3fa12e5a414e290e59eeaa6bdfa34c06ff34593
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index d46ddb82770e..8531a724ee4c 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -43,11 +43,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "saga";
-  version = "9.14.0";
+  version = "9.14.2";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${finalAttrs.version}.tar.gz";
-    hash = "sha256-jkRO9jxixT46Hb+I1QqUqtYG9tG/1sffE4bjPtIwU5w=";
+    hash = "sha256-X1hbALa7en3DXj26MQ/i2jKXeFAS++NoicAyaVhr02E=";
   };
 
   sourceRoot = "saga-${finalAttrs.version}/saga-gis";
