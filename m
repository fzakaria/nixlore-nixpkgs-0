From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conftest: 0.71.0 -> 0.71.1
Date: Thu, 15 Oct 2026 19:32:13 +0000
Message-ID: <574575.patch.b361a902b92d@nixpkgs.nixlore.dev>
In-Reply-To: <574575@nixpkgs.nixlore.dev>
References: <574575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574575/commits/b361a902b92d7a0b6c00819706698e7717f225d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conftest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conftest/package.nix b/pkgs/by-name/co/conftest/package.nix
index 77be3c711619..d6248fc27d2a 100644
--- a/pkgs/by-name/co/conftest/package.nix
+++ b/pkgs/by-name/co/conftest/package.nix
@@ -11,7 +11,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "conftest";
-  version = "0.71.0";
+  version = "0.71.1";
 
   __darwinAllowLocalNetworking = true; # required for tests
 
@@ -19,9 +19,9 @@ buildGoModule (finalAttrs: {
     owner = "open-policy-agent";
     repo = "conftest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7nz+0NRoGPnY+u6Sj7l//z/i4vW1S173AoUDIS0LuaI=";
+    hash = "sha256-xu0Q46/pJzrA2Ps3iTOfHBcQQz0hoviWxbHih7bUfvk=";
   };
-  vendorHash = "sha256-ie0U9LkqZgVhduIIvJ9Mp1VljgEKyW3FWtQ/1mF/DIg=";
+  vendorHash = "sha256-MVOJ8VBw8X3jQ5/nuvf3C89qZE7SUG+Unx4UYimwWcQ=";
 
   ldflags = [
     "-s"
