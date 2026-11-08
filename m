From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icon-library: 0.0.22 -> 0.0.23
Date: Sun, 08 Nov 2026 16:05:02 +0000
Message-ID: <584987.patch.c314a5148478@nixpkgs.nixlore.dev>
In-Reply-To: <584987@nixpkgs.nixlore.dev>
References: <584987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584987/commits/c314a5148478ce031c35157fc344b7b7cd3bb3fe
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://gitlab.gnome.org/World/design/icon-library/-/compare/0.0.22...0.0.23
---
 pkgs/by-name/ic/icon-library/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ic/icon-library/package.nix b/pkgs/by-name/ic/icon-library/package.nix
index 425df1b3b40c..ac508df32d53 100644
--- a/pkgs/by-name/ic/icon-library/package.nix
+++ b/pkgs/by-name/ic/icon-library/package.nix
@@ -21,7 +21,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "icon-library";
-  version = "0.0.22";
+  version = "0.0.23";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -29,12 +29,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "design";
     repo = "icon-library";
     tag = finalAttrs.version;
-    hash = "sha256-XpvD7AYFx3GRcYqdDBrMo7vQIUYaE3zxtsoSgLNDDzU=";
+    hash = "sha256-HQw8xq444dw2KKynr7CHTwyU+ot+dGHwRTW+jL4tJks=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-OkVUAQnui0PzYXjoC6nTcLNqD/TLkz5pVtjV+7KSUq4=";
+    hash = "sha256-vyr86WF/GgXiKhibCwsKAfv6svtGayz2RsdYs1+rXSw=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
