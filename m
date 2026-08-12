From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fvs2: 0.9.0 -> 0.11.0
Date: Wed, 12 Aug 2026 16:04:47 +0000
Message-ID: <551930.patch.ef1c59d18ead@nixpkgs.nixlore.dev>
In-Reply-To: <551930@nixpkgs.nixlore.dev>
References: <551930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551930/commits/ef1c59d18ead33aafbe6fc3d315234ebbb322518
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fv/fvs2/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fv/fvs2/package.nix b/pkgs/by-name/fv/fvs2/package.nix
index 5af2caeaea38..9956fc36c9ba 100644
--- a/pkgs/by-name/fv/fvs2/package.nix
+++ b/pkgs/by-name/fv/fvs2/package.nix
@@ -8,22 +8,22 @@ let
   core = fetchFromGitHub {
     owner = "fvs-lab";
     repo = "core";
-    tag = "v0.1.1";
-    hash = "sha256-vEQhV9wInqxgJlSyhgp0BV5VaYBJVtqcPrdN2NP33i4=";
+    tag = "v0.1.3";
+    hash = "sha256-9AjUaTRBrcNr1yYakzXfLBuRCKqDIrVwrEKlQgb4m0o=";
   };
 in
 buildGoModule (finalAttrs: {
   pname = "fvs2";
-  version = "0.9.0";
+  version = "0.11.0";
 
   src = fetchFromGitHub {
     owner = "fvs-lab";
     repo = "fvs2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lJZd9QbvjArYMSXG6qHcaxaAe5UOPpko/TXD2L8yxDA=";
+    hash = "sha256-j/jUz/WGOy7qtGDfARtVf1Tv1thk434eRVbq3ePC7RQ=";
   };
 
-  vendorHash = "sha256-FUst0ccxpZS3NjvthQQE7CVlULWPhXj8KA2cOoksLGI=";
+  vendorHash = "sha256-gzI8mKGJWRJqUkscOU3wXTscZO+9i6MLKCoyMLkymUY=";
 
   # Needed for build time tests
   nativeBuildInputs = [ git ];
