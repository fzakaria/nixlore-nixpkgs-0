From: "benthecarman" <benthecarman@live.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lndinit: 0.1.22-beta -> 0.1.36-beta
Date: Tue, 18 Aug 2026 20:32:35 +0000
Message-ID: <554054.patch.6f2b712ef563@nixpkgs.nixlore.dev>
In-Reply-To: <554054@nixpkgs.nixlore.dev>
References: <554054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554054/commits/6f2b712ef56358fd5b18b5e0c2645614c4acd5e4
X-GitHub-Login: benthecarman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ln/lndinit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ln/lndinit/package.nix b/pkgs/by-name/ln/lndinit/package.nix
index 70ba0944074a..631402631fb0 100644
--- a/pkgs/by-name/ln/lndinit/package.nix
+++ b/pkgs/by-name/ln/lndinit/package.nix
@@ -5,16 +5,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "lndinit";
-  version = "0.1.22-beta";
+  version = "0.1.36-beta";
 
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lndinit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KXCObRUhXTEeb48hnQYrnb55g+nJomr52IIVpFDn+nY=";
+    hash = "sha256-2rFiDy1yVXqI0ag8fsifx9sCCu0BbwSj9U7bzU352dc=";
   };
 
-  vendorHash = "sha256-peyLhDEH9DKHAQfxVCvv92DErHjidA3DSjpN357Px6M=";
+  vendorHash = "sha256-vLatsVG4VUtSAJtOiZgy4zWdh9Qs4cwkz0CaUTRZ3oE=";
 
   subPackages = [ "." ];
 
