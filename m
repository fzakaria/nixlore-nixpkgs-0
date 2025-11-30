From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matio: 1.5.28 -> 1.5.29
Date: Sun, 30 Nov 2025 23:41:22 +0000
Message-ID: <466685.patch.503d8fe7c885@nixpkgs.nixlore.dev>
In-Reply-To: <466685@nixpkgs.nixlore.dev>
References: <466685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466685/commits/503d8fe7c8858dc7533c84dd4e19ea04881f04ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-2337 and CVE-2025-2338.

https://github.com/tbeu/matio/releases/tag/v1.5.29
(cherry picked from commit 5e4a17d7ef76252ce7299354c29a4fc57a7051d1)
---
 pkgs/by-name/ma/matio/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matio/package.nix b/pkgs/by-name/ma/matio/package.nix
index 77a71345ae13..9cc0c0cf155a 100644
--- a/pkgs/by-name/ma/matio/package.nix
+++ b/pkgs/by-name/ma/matio/package.nix
@@ -13,11 +13,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "matio";
-  version = "1.5.28";
+  version = "1.5.29";
 
   src = fetchurl {
     url = "mirror://sourceforge/matio/matio-${finalAttrs.version}.tar.gz";
-    hash = "sha256-naaYk0ohVprwWOY0hWRmb0UCnmwrCHjKDY+WCb93uNg=";
+    hash = "sha256-2eX3ovLFlO/xX1UONHKbAZkc3VoCilWL6M5ZWzIjOvs=";
   };
 
   configureFlags = [ "ac_cv_va_copy=1" ];
