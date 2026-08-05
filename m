From: "ShouviT" <showhy@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.20.2 ->2.22.0
Date: Wed, 05 Aug 2026 10:49:24 +0000
Message-ID: <549489.patch.bca4583d6907@nixpkgs.nixlore.dev>
In-Reply-To: <549489@nixpkgs.nixlore.dev>
References: <549489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549489/commits/bca4583d6907e77aab0211b6f063aa6fb19b27d2
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 8712f4d89f91..675da3911166 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.20.2";
-  npmDepsHash = "sha256-xm9VdnjAxeCi/wyD/otqlv0ioqb53eORcELoyPY7PK8=";
+  version = "2.22.0";
+  npmDepsHash = "sha256-pF8l7KALGVtHVbcgaJRNcop1IQBa56OPZkBvUQ7emFs=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t2VCOSpdpfRIEuck3kiJ9SWcnQzYEHbPDDRhnX2l0+k=";
+    hash = "sha256-kGKKK8ENPbcNRZkk8dbF6YfSFL209oyrRoX818OQ5l4=";
   };
 
   npmWorkspace = "apps/desktop";
