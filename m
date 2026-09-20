From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkrzw: 1.0.32 -> 1.0.34
Date: Sun, 20 Sep 2026 12:39:50 +0000
Message-ID: <565225.patch.14888f03fd45@nixpkgs.nixlore.dev>
In-Reply-To: <565225@nixpkgs.nixlore.dev>
References: <565225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565225/commits/14888f03fd45684e6efd5d9248189023332df239
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tk/tkrzw/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tk/tkrzw/package.nix b/pkgs/by-name/tk/tkrzw/package.nix
index 4b025502418c..0e291fccad4f 100644
--- a/pkgs/by-name/tk/tkrzw/package.nix
+++ b/pkgs/by-name/tk/tkrzw/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tkrzw";
-  version = "1.0.32";
+  version = "1.0.34";
   # TODO: defeat multi-output reference cycles
 
   src = fetchurl {
     url = "https://dbmx.net/tkrzw/pkg/tkrzw-${finalAttrs.version}.tar.gz";
-    hash = "sha256-00BN+saJhjK2l4DA8JlMX2upYhkaYcmw9LU7qLsncxw=";
+    hash = "sha256-r+iUwVMv7aCGt6lGcvQS+AF1jL6BQx/TyIUU+ifr42k=";
   };
 
   postPatch = ''
