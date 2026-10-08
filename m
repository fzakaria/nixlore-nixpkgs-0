From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playdate-sdk: 3.1.1 -> 3.1.2
Date: Thu, 08 Oct 2026 00:43:07 +0000
Message-ID: <571562.patch.384eb97f0803@nixpkgs.nixlore.dev>
In-Reply-To: <571562@nixpkgs.nixlore.dev>
References: <571562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571562/commits/384eb97f0803298eaee45adcfb53262956976cbc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playdate-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
index 6fc2bd660d7a..9e126213f40a 100644
--- a/pkgs/by-name/pl/playdate-sdk/package.nix
+++ b/pkgs/by-name/pl/playdate-sdk/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "playdate-sdk";
-  version = "3.1.1";
+  version = "3.1.2";
 
   src = fetchurl {
     url = "https://download.panic.com/playdate_sdk/Linux/PlaydateSDK-${version}.tar.gz";
-    sha256 = "sha256-K2RXTlZAoT/lZFlE+LUWnrX05MzgQ0gt3B1sRzXhFWs=";
+    sha256 = "sha256-fj2RJhHoL3kAev0qOp5ooZyL/HAltfdhgF8hNoRw15M=";
   };
 
   srcScript = ./playdate-simulator-wrapper.sh;
