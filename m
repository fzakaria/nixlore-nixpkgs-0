From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zennotes-desktop: 2.32.0 -> 2.33.0
Date: Thu, 20 Aug 2026 16:54:21 +0000
Message-ID: <554739.patch.499c02b5c286@nixpkgs.nixlore.dev>
In-Reply-To: <554739@nixpkgs.nixlore.dev>
References: <554739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554739/commits/499c02b5c2869780af619c0fdeb9e5ab6e7ee8da
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index 214a1f35ba39..3d35a058b7d7 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.32.0";
-  npmDepsHash = "sha256-81wERwkfhsOfPGjaXVvCUTZUmhyUx3RtgJhiXW6GgcI=";
+  version = "2.33.0";
+  npmDepsHash = "sha256-uGGJHHlQ5kACktJ15K394utoy6EY61AjRVZ7LD6nSOw=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-idt/oQFRkl9Lybm4fss2KLSmF3F82tv/fkQAFWTYwpg=";
+    hash = "sha256-cqCGRv//h0CkDuXRN9QcLjk6IVQmknTLNbVRu5upm10=";
   };
 
   npmWorkspace = "apps/desktop";
