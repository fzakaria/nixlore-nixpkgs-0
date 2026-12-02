From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-alloydb-auth-proxy: 1.17.2 -> 1.18.0
Date: Wed, 02 Dec 2026 05:51:35 +0000
Message-ID: <596439.patch.0745b0f6d5ca@nixpkgs.nixlore.dev>
In-Reply-To: <596439@nixpkgs.nixlore.dev>
References: <596439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596439/commits/0745b0f6d5caf437d44f23ea9e8bfb129d0bc4c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/google-alloydb-auth-proxy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
index d34d5bf0f07a..c21f09466369 100644
--- a/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
+++ b/pkgs/by-name/go/google-alloydb-auth-proxy/package.nix
@@ -7,18 +7,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "google-alloydb-auth-proxy";
-  version = "1.17.2";
+  version = "1.18.0";
 
   src = fetchFromGitHub {
     owner = "GoogleCloudPlatform";
     repo = "alloydb-auth-proxy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tY+5mn4aJizXa3CeFvwXql8h+qnE6tOnpjEa/KMEcc8=";
+    hash = "sha256-I2hJRLojlj2pp6C3emD3WtemrMGIBd5XPXVw2dFqDoQ=";
   };
 
   subPackages = [ "." ];
 
-  vendorHash = "sha256-Tq3ARTk39CLsbRTfsYJ3dZ+sDxT9+MCLUCiJfC3+NEo=";
+  vendorHash = "sha256-k2W3iQMxLXwNPSRg6DJ8dnS8ni2CJh+XeRlCEcF1Wwk=";
 
   checkFlags = [
     "-short"
