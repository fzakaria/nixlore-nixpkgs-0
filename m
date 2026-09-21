From: "Nia" <hakase@litdevs.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shottr: 1.9.1 -> 1.9.2
Date: Mon, 21 Sep 2026 06:29:39 +0000
Message-ID: <565423.patch.7697292d02f7@nixpkgs.nixlore.dev>
In-Reply-To: <565423@nixpkgs.nixlore.dev>
References: <565423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565423/commits/7697292d02f7cda13611b33167dc06089be0e136
X-GitHub-Login: nyakase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shottr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
index cea2418ea6f5..80ffb6c9a61d 100644
--- a/pkgs/by-name/sh/shottr/package.nix
+++ b/pkgs/by-name/sh/shottr/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shottr";
-  version = "1.9.1";
+  version = "1.9.2";
 
   src = fetchurl {
     url = "https://shottr.cc/dl/Shottr-${finalAttrs.version}.dmg";
-    hash = "sha256-C/15fbz+xSpeEitQBirWuVSEf+O1PWdsBaxDYfUM5bM=";
+    hash = "sha256-iaZMZhXNOVUzYijpT/rx10zGne+IxwAW5X35tI2sI6U=";
   };
 
   nativeBuildInputs = [ undmg ];
