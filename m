From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ananicy-rules-cachyos: 0-unstable-2026-04-23 -> 0-unstable-2026-05-12
Date: Mon, 04 May 2026 00:04:38 +0000
Message-ID: <516279.patch.4f700763a379@nixpkgs.nixlore.dev>
In-Reply-To: <516279@nixpkgs.nixlore.dev>
References: <516279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516279/commits/4f700763a379cd799d1900994d38bdca8c569292
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/ananicy-rules-cachyos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
index 778010390840..a1206daf52c4 100644
--- a/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
+++ b/pkgs/by-name/an/ananicy-rules-cachyos/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "ananicy-rules-cachyos";
-  version = "0-unstable-2026-04-23";
+  version = "0-unstable-2026-05-12";
 
   src = fetchFromGitHub {
     owner = "CachyOS";
     repo = "ananicy-rules";
-    rev = "dcae8ac6b1213f82015135a09780c07ac54ff378";
-    hash = "sha256-rkNczo6MxmLWpSnC1SGza21Gwns1FV/ZxXBTRBZ3xM4=";
+    rev = "96d10aba6ead2862c4cc34bd6c9f1fabfeb4bee6";
+    hash = "sha256-YCt0XL+t7kMPQjWaLZrQGXDu5LjPqHye4T0t906tOXA=";
   };
 
   dontConfigure = true;
