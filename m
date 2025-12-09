From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eliza: 0-unstable-2025-11-26 -> 0-unstable-2025-12-03
Date: Tue, 09 Dec 2025 16:47:17 +0000
Message-ID: <469346.patch.a11638bcc801@nixpkgs.nixlore.dev>
In-Reply-To: <469346@nixpkgs.nixlore.dev>
References: <469346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469346/commits/a11638bcc801e33d3b0cd60290c0d449432858a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eliza/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/el/eliza/package.nix b/pkgs/by-name/el/eliza/package.nix
index eab0d8f74b49..252f4b184fdd 100644
--- a/pkgs/by-name/el/eliza/package.nix
+++ b/pkgs/by-name/el/eliza/package.nix
@@ -7,12 +7,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "eliza";
-  version = "0-unstable-2025-11-26";
+  version = "0-unstable-2025-12-03";
   src = fetchFromGitHub {
     owner = "anthay";
     repo = "ELIZA";
-    rev = "602c0da7a40a6c7d194268d781aaee3bdb8e8607";
-    hash = "sha256-GFTsm1LJf+c2sxrg4ZIlzO06UtZITP/AlPDckAxiwYc=";
+    rev = "73066e8d1ccf77990ab501988aec65a8a5c23408";
+    hash = "sha256-wcJusigyvZcAkYRd7+tf09ZGHynUQsnK+Eg7mwlZbfc=";
   };
 
   doCheck = true;
