From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lens: 2026.10.261408 -> 2026.11.91422
Date: Fri, 13 Nov 2026 17:29:39 +0000
Message-ID: <587770.patch.1561361a302b@nixpkgs.nixlore.dev>
In-Reply-To: <587770@nixpkgs.nixlore.dev>
References: <587770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587770/commits/1561361a302be482864dd4c56c283446b33e8c15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lens/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/le/lens/package.nix b/pkgs/by-name/le/lens/package.nix
index a754224fe2d6..6134b79944a5 100644
--- a/pkgs/by-name/le/lens/package.nix
+++ b/pkgs/by-name/le/lens/package.nix
@@ -8,16 +8,16 @@
 let
 
   pname = "lens-desktop";
-  version = "2026.10.261408";
+  version = "2026.11.91422";
 
   sources = {
     x86_64-linux = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest.x86_64.AppImage";
-      hash = "sha512-I24wkF3qxHbiYJ1nJEAT4jBVyKVTMKFrwOErLFXOyz++CVDC6L399n1gSAZaGPB43vzviQzrILD8UojTAl2ZMA==";
+      hash = "sha512-uAD0Ikh6K67mqwDymu0D0MeWL3XBhn+kVSvMPhTWbKnqtiQmDxj1KG21NMw8y+duZMoDQrp5fsR8oneOIA2LQQ==";
     };
     aarch64-darwin = {
       url = "https://api.k8slens.dev/binaries/Lens-${version}-latest-arm64.dmg";
-      hash = "sha512-2G0thB91JpSQGtpGXxL9N9vMYWWxfaVFTWiOMtnuQnMOjS+xq7kmoPOLB3FZDAWxvUNBWXnOdKW7NCvMJ9+ZwA==";
+      hash = "sha512-MPmq30YrYxTho+FBXFe6eBKWibpaFxFSzxHJSWNbwg+mxKDWnAm3Bki9RmWCuyPoRXdiJktn3uPa/HO1ShwNyQ==";
     };
   };
 
