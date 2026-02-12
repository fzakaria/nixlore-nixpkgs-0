From: "Kilian Koeltzsch" <me@kilian.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tuist: 4.81.1 -> 4.144.0
Date: Thu, 12 Feb 2026 10:25:34 +0000
Message-ID: <489752.patch.4884ce61f662@nixpkgs.nixlore.dev>
In-Reply-To: <489752@nixpkgs.nixlore.dev>
References: <489752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489752/commits/4884ce61f6627a9cd5ae03be425600dab10eabca
X-GitHub-Login: kiliankoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tuist/tuist/releases/tag/4.144.0
---
 pkgs/by-name/tu/tuist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tuist/package.nix b/pkgs/by-name/tu/tuist/package.nix
index 79e6e38c89cb..12296f5ac958 100644
--- a/pkgs/by-name/tu/tuist/package.nix
+++ b/pkgs/by-name/tu/tuist/package.nix
@@ -8,11 +8,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tuist";
-  version = "4.81.1";
+  version = "4.144.0";
 
   src = fetchurl {
     url = "https://github.com/tuist/tuist/releases/download/${finalAttrs.version}/tuist.zip";
-    hash = "sha256-mBgkYcV9p2m53CSHl2FuVLkyQFyPrckt9lgwGiVB3wA=";
+    hash = "sha256-t6nqGnrIwZQFfji7r1I2MvV0e8MFtUTlpOmOi8i8aYM=";
   };
 
   dontUnpack = true;
