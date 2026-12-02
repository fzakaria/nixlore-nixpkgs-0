From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmaniaPackages.itg3encore: 0-unstable-2026-11-21 -> 0-unstable-2026-11-30
Date: Wed, 02 Dec 2026 01:25:04 +0000
Message-ID: <596367.patch.3295e8b7f148@nixpkgs.nixlore.dev>
In-Reply-To: <596367@nixpkgs.nixlore.dev>
References: <596367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596367/commits/3295e8b7f148d6c67b51db371530040f5901956b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/it/itgmania/themes/itg3encore.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/it/itgmania/themes/itg3encore.nix b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
index 82c3be283e03..1f9c97d92d69 100644
--- a/pkgs/by-name/it/itgmania/themes/itg3encore.nix
+++ b/pkgs/by-name/it/itgmania/themes/itg3encore.nix
@@ -6,13 +6,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "itg3encore";
-  version = "0-unstable-2026-11-21";
+  version = "0-unstable-2026-11-30";
 
   src = fetchFromGitHub {
     owner = "DarkBahamut162";
     repo = "itg3encore";
-    rev = "6a7006c4c9726d302e54ccd6d85a718e03a11d5a";
-    hash = "sha256-AduW2+MhRFxHGXySziuz/IK8cLAjBjUMr62JmUyAiJA=";
+    rev = "02d545281d42b4f319920856e04bcb37955b53da";
+    hash = "sha256-ghk3kAv/O7KmXd1SAezd2ro8/HhbXR2r9aoH2Axc9bY=";
   };
 
   postInstall = ''
