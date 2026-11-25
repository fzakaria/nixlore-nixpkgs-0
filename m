From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jumppad: 0.29.0 -> 0.30.0
Date: Wed, 25 Nov 2026 16:41:21 +0000
Message-ID: <593154.patch.e8cd3bfb5ae5@nixpkgs.nixlore.dev>
In-Reply-To: <593154@nixpkgs.nixlore.dev>
References: <593154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593154/commits/e8cd3bfb5ae5778928872d23a45f6db8b4880c06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ju/jumppad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ju/jumppad/package.nix b/pkgs/by-name/ju/jumppad/package.nix
index 0d3649ed1f6d..f1e53abb8c6c 100644
--- a/pkgs/by-name/ju/jumppad/package.nix
+++ b/pkgs/by-name/ju/jumppad/package.nix
@@ -6,15 +6,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "jumppad";
-  version = "0.29.0";
+  version = "0.30.0";
 
   src = fetchFromGitHub {
     owner = "jumppad-labs";
     repo = "jumppad";
     rev = finalAttrs.version;
-    hash = "sha256-COD3kKtHOG5JHujT2+Z6sjZx3zZ9eiwPLIhKj5wxKsE=";
+    hash = "sha256-FsFpom34wuFt8E7R3w0ZrFJMk+W+69ulxjJ2oeuyroc=";
   };
-  vendorHash = "sha256-5eI41EKgi61dVFAvsgxI2Vk1zrxtVinxYKquKlaSOyQ=";
+  vendorHash = "sha256-QHvpDMNRFr0ONjv73pDUTylHhknpPtDsi2vN9n+YlZE=";
 
   subPackages = [ "." ];
 
