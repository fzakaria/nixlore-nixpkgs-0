From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcrd: 1.8.1 -> 2.1.5
Date: Fri, 15 May 2026 18:02:51 +0000
Message-ID: <520574.patch.511070488891@nixpkgs.nixlore.dev>
In-Reply-To: <520574@nixpkgs.nixlore.dev>
References: <520574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520574/commits/511070488891ef689212aef4b4c62ffcd808e2e0
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dc/dcrd/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/dc/dcrd/package.nix b/pkgs/by-name/dc/dcrd/package.nix
index 6830f63cc9e0..e69ffc91c3d1 100644
--- a/pkgs/by-name/dc/dcrd/package.nix
+++ b/pkgs/by-name/dc/dcrd/package.nix
@@ -7,24 +7,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "dcrd";
-  version = "1.8.1";
+  version = "2.1.5";
 
   src = fetchFromGitHub {
     owner = "decred";
     repo = "dcrd";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-nSocqwXgJhvfbdElddbb1gGxoygmtVtK6DbiSuMxYew=";
+    hash = "sha256-EzNohMu0jLhQJwI16xKupH/riLKvtC1edMw5l6Bxj/I=";
   };
 
-  patches = [
-    (fetchpatch {
-      name = "dcrd-appdata-env-variable.patch";
-      url = "https://github.com/decred/dcrd/pull/3152/commits/216132d7d852f3f2e2a6bf7f739f47ed62ac9387.patch";
-      hash = "sha256-R1GzP0qVP5XW1GnSJqFOpJVnwrVi/62tL1L2mc33+Dw=";
-    })
-  ];
-
-  vendorHash = "sha256-Napcfj1+KjQ21Jb/qpIzg2W/grzun2Pz5FV5yIBXoTo=";
+  vendorHash = "sha256-iUfTHzwjG+TyaHyhs4MGBCvfxah+Wv1+syFkiiaMLeU=";
 
   subPackages = [
     "."
