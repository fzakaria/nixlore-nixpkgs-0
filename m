From: "Christopher Kaster" <me@atomicptr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playdate-sdk: 3.1.0 -> 3.1.1
Date: Mon, 03 Aug 2026 13:37:20 +0000
Message-ID: <548822.patch.634617b8ab25@nixpkgs.nixlore.dev>
In-Reply-To: <548822@nixpkgs.nixlore.dev>
References: <548822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548822/commits/634617b8ab2563c8b87e75fdd806cc61dc61cc1d
X-GitHub-Login: atomicptr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/playdate-sdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pl/playdate-sdk/package.nix b/pkgs/by-name/pl/playdate-sdk/package.nix
index 7d1273b27307..6fc2bd660d7a 100644
--- a/pkgs/by-name/pl/playdate-sdk/package.nix
+++ b/pkgs/by-name/pl/playdate-sdk/package.nix
@@ -14,11 +14,11 @@
 
 stdenv.mkDerivation rec {
   pname = "playdate-sdk";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchurl {
     url = "https://download.panic.com/playdate_sdk/Linux/PlaydateSDK-${version}.tar.gz";
-    sha256 = "sha256-yKEl3UpVY3lB9LxAsx0RotTsNHv8WS76ZqpzRi6BSZg=";
+    sha256 = "sha256-K2RXTlZAoT/lZFlE+LUWnrX05MzgQ0gt3B1sRzXhFWs=";
   };
 
   srcScript = ./playdate-simulator-wrapper.sh;
