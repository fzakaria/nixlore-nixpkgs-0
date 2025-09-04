From: "Guanran Wang" <guanran928@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pocket-id: 1.9.1 -> 1.10.0
Date: Thu, 04 Sep 2025 13:50:57 +0000
Message-ID: <440172.patch.e49f1ccdf2ae@nixpkgs.nixlore.dev>
In-Reply-To: <440172@nixpkgs.nixlore.dev>
References: <440172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440172/commits/e49f1ccdf2ae5a8903d9fb7797fe73bd8de90785
X-GitHub-Login: Guanran928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pocket-id/pocket-id/releases/tag/v1.10.0
---
 pkgs/by-name/po/pocket-id/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pocket-id/package.nix b/pkgs/by-name/po/pocket-id/package.nix
index 2dd0f0178ee9..2f05e92a7722 100644
--- a/pkgs/by-name/po/pocket-id/package.nix
+++ b/pkgs/by-name/po/pocket-id/package.nix
@@ -11,13 +11,13 @@
 
 buildGo125Module (finalAttrs: {
   pname = "pocket-id";
-  version = "1.9.1";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     owner = "pocket-id";
     repo = "pocket-id";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3sUkEbC96/XUR1tvCmxu56hPh7Ag/sD6/pGrq9JhHC8=";
+    hash = "sha256-YAQT7ORRg27ORh57NTE8F89iNfw+3gd1xPM8f4zHKm4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/backend";
@@ -49,7 +49,7 @@ buildGo125Module (finalAttrs: {
     pnpmDeps = pnpm_10.fetchDeps {
       inherit (finalAttrs) pname version src;
       fetcherVersion = 1;
-      hash = "sha256-q2oXyFVdaDfJ4NFDt26/VJVXzQLCuKXHtCx1mah6Js8=";
+      hash = "sha256-Gjj2iFQ15Tso0gXihFH96nW49GJleOU323shBE7VgJ4=";
     };
 
     env.BUILD_OUTPUT_PATH = "dist";
