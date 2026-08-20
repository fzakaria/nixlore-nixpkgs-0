From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] zennotes-desktop: 2.33.0 -> 2.34.0
Date: Thu, 20 Aug 2026 16:54:22 +0000
Message-ID: <554739.patch.92efa7171bbf@nixpkgs.nixlore.dev>
In-Reply-To: <554739@nixpkgs.nixlore.dev>
References: <554739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554739/commits/92efa7171bbf8daca8ad32052f802d15f0387f74
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 3d35a058b7d7..8a7eb3a344bb 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.33.0";
-  npmDepsHash = "sha256-uGGJHHlQ5kACktJ15K394utoy6EY61AjRVZ7LD6nSOw=";
+  version = "2.34.0";
+  npmDepsHash = "sha256-NVpP0BK4UowGih39ViOvD5UEFSZoHV4o4s85NrGZz2U=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cqCGRv//h0CkDuXRN9QcLjk6IVQmknTLNbVRu5upm10=";
+    hash = "sha256-OKNEeZf7OLTVVqcvsQ+u4ehx+JAqF1YJvHiA+3Kw4Ao=";
   };
 
   npmWorkspace = "apps/desktop";
