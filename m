From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sshwifty: 0.4.12-beta-release -> 0.4.13-beta-release
Date: Wed, 02 Dec 2026 03:58:55 +0000
Message-ID: <596409.patch.f0b80a55460b@nixpkgs.nixlore.dev>
In-Reply-To: <596409@nixpkgs.nixlore.dev>
References: <596409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596409/commits/f0b80a55460bb4292d971f17f97ffd7561ba1617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sshwifty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sshwifty/package.nix b/pkgs/by-name/ss/sshwifty/package.nix
index 9eb298f3db82..8f7f08649970 100644
--- a/pkgs/by-name/ss/sshwifty/package.nix
+++ b/pkgs/by-name/ss/sshwifty/package.nix
@@ -13,13 +13,13 @@
 # so let's build using the latest Go available in nixpkgs.
 buildGoLatestModule (finalAttrs: {
   pname = "sshwifty";
-  version = "0.4.12-beta-release";
+  version = "0.4.13-beta-release";
 
   src = fetchFromGitHub {
     owner = "nirui";
     repo = "sshwifty";
     tag = finalAttrs.version;
-    hash = "sha256-zp/TqvjAb+yDOVkFXjXML/TxomIyPEG8fLq6BeDnSxU=";
+    hash = "sha256-WAtPN5IAzKmbhcx3nrPbjoTS6EPkmo77hBPt7rzX2C8=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +34,7 @@ buildGoLatestModule (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-t6g83QNq5hCNXPx5dcYYCaBJbjyXAao33qvdbZFCxvo=";
+    hash = "sha256-x+7CwjWFBmP48F+FYwTn/gIpUlet5dbCcmFJcc5/t3Q=";
   };
 
   vendorHash = "sha256-fXQW97/ztjerM62rw1k1ZKD2LSBV2iKLZkk1hJ7HhXE=";
