From: "Daniel Schaefer" <dhs@frame.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wireless-regdb: Fix homepage
Date: Fri, 24 Oct 2025 15:49:27 +0000
Message-ID: <455279.patch.63404a95fb91@nixpkgs.nixlore.dev>
In-Reply-To: <455279@nixpkgs.nixlore.dev>
References: <455279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455279/commits/63404a95fb910362f81798effe812f2a93006080
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old homepage URL doesn't exist anymore.

Signed-off-by: Daniel Schaefer <dhs@frame.work>
---
 pkgs/by-name/wi/wireless-regdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/wi/wireless-regdb/package.nix b/pkgs/by-name/wi/wireless-regdb/package.nix
index f07d4f3e2652..a7b6b5bc2d73 100644
--- a/pkgs/by-name/wi/wireless-regdb/package.nix
+++ b/pkgs/by-name/wi/wireless-regdb/package.nix
@@ -25,7 +25,7 @@ stdenvNoCC.mkDerivation rec {
 
   meta = with lib; {
     description = "Wireless regulatory database for CRDA";
-    homepage = "http://wireless.kernel.org/en/developers/Regulatory/";
+    homepage = "https://wireless.docs.kernel.org/en/latest/en/developers/regulatory/wireless-regdb.html";
     license = licenses.isc;
     platforms = platforms.all;
     maintainers = with maintainers; [ fpletz ];
