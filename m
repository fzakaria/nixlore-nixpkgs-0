From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] osdlyrics: 0.6.0 -> 0.6.1
Date: Sun, 15 Nov 2026 10:10:39 +0000
Message-ID: <588535.patch.37abb849f4ff@nixpkgs.nixlore.dev>
In-Reply-To: <588535@nixpkgs.nixlore.dev>
References: <588535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588535/commits/37abb849f4ffb9833a43c5c5b7a1bf732543f984
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/os/osdlyrics/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/os/osdlyrics/package.nix b/pkgs/by-name/os/osdlyrics/package.nix
index 5744c508b030..9e10ca0fabb9 100644
--- a/pkgs/by-name/os/osdlyrics/package.nix
+++ b/pkgs/by-name/os/osdlyrics/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "osdlyrics";
-  version = "0.6.0";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "osdlyrics";
     repo = "osdlyrics";
     tag = finalAttrs.version;
-    hash = "sha256-9/yl7UHd8fx/8IofeGRFQBCTIhKKYFZDV1zoQ6aikDA=";
+    hash = "sha256-POQMCNjVIG4iuOKPteIp0pPmT6MMLyQifoXyn3dav68=";
   };
 
   nativeBuildInputs = [
