From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zennotes-desktop: 2.61.0 -> 2.63.0
Date: Mon, 05 Oct 2026 22:43:08 +0000
Message-ID: <570652.patch.53697e930f01@nixpkgs.nixlore.dev>
In-Reply-To: <570652@nixpkgs.nixlore.dev>
References: <570652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570652/commits/53697e930f0149a80b749fb5b2baa2fe75ad27d2
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index fdc7da9a4701..e8d6cf82e77e 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.61.0";
-  npmDepsHash = "sha256-yW5TyWaTJMk28ADM62tyD3YxYz7gMzMBsi3ZoqZFSE0=";
+  version = "2.63.0";
+  npmDepsHash = "sha256-QpCWA7hLKT1EB5WQ0Alz7fia10+5Lv7lkiexBTU0jq8=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jCCcHAzgm1bH2+WqsrmAvG52mcXbrCbgeb0UlnaPPoU=";
+    hash = "sha256-cK8+muk0QZbyoOl9cnK8wLYO6sEg2CAybOqlHALDFtw=";
   };
 
   npmWorkspace = "apps/desktop";
