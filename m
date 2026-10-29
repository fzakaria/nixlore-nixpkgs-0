From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpipe: 24.6 -> 24.9
Date: Thu, 29 Oct 2026 09:06:28 +0000
Message-ID: <580431.patch.6699f7444656@nixpkgs.nixlore.dev>
In-Reply-To: <580431@nixpkgs.nixlore.dev>
References: <580431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580431/commits/6699f74446565d0b48c7af5c3cad00a15d2e35c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpipe/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 411380db117e..57730bda1be1 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -39,7 +39,7 @@ let
 
   hash =
     {
-      x86_64-linux = "sha256-IWH68iJbunTRGPNuDabZ+MLjuKEkKAWCBEbAH/sfajg=";
+      x86_64-linux = "sha256-5Dmw1lPal6sZC4R/A5S2AvlsO6HH1lVIwft/j9K4Qiw=";
     }
     .${system} or throwSystem;
 
@@ -48,7 +48,7 @@ let
 in
 stdenvNoCC.mkDerivation rec {
   pname = "xpipe";
-  version = "24.6";
+  version = "24.9";
 
   src = fetchzip {
     url = "https://github.com/xpipe-io/xpipe/releases/download/${version}/xpipe-portable-linux-${arch}.tar.gz";
