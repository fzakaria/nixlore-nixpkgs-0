From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tranquil-pds-frontend: 0.9.1 -> 0.10.0
Date: Tue, 08 Dec 2026 16:17:33 +0000
Message-ID: <599471.patch.de06e30a56d6@nixpkgs.nixlore.dev>
In-Reply-To: <599471@nixpkgs.nixlore.dev>
References: <599471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599471/commits/de06e30a56d6b123515391999a1ae58369d73773
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://tangled.org/tranquil.farm/tranquil-pds/blob/main/CHANGELOG.md#0100
---
 pkgs/by-name/tr/tranquil-pds-frontend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
index cb8160ae6044..874a11b56052 100644
--- a/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
+++ b/pkgs/by-name/tr/tranquil-pds-frontend/package.nix
@@ -12,12 +12,12 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "tranquil-frontend";
-  version = "0.9.1";
+  version = "0.10.0";
 
   src = fetchFromTangled {
     did = "did:plc:jj6ajj6duxnlthwtnob4qyuv";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G+8jFPbBzXLE40sC8oxfSUVU1T8aFlb6GJJ+nGvs1iY=";
+    hash = "sha256-awh86cu/Ujvi6iQOswgen4H3AeY37KZjvkgXz7nj1P0=";
   };
   sourceRoot = "${finalAttrs.src.name}/frontend";
 
@@ -30,7 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-XW18EsInZHOpg9rYC/W7PDl5D0458VnKUswone6rWwI=";
+    hash = "sha256-/208GoRgQOWAIEMj4aIMgE7uYbh3g2nNXZuyufP7+YQ=";
   };
 
   strictDeps = true;
