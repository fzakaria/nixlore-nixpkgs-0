From: "rafanochi" <zawkindev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] e-imzo-manager: 1.1.0 -> 1.2.0
Date: Tue, 03 Mar 2026 07:17:49 +0000
Message-ID: <496113.patch.465a98f44d75@nixpkgs.nixlore.dev>
In-Reply-To: <496113@nixpkgs.nixlore.dev>
References: <496113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496113/commits/465a98f44d757ad23d8660f41f0a7a9eaf1e8512
X-GitHub-Login: rafanochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/e-/e-imzo-manager/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/e-/e-imzo-manager/package.nix b/pkgs/by-name/e-/e-imzo-manager/package.nix
index 1ec13b8ae07a..e0f05cd3cbac 100644
--- a/pkgs/by-name/e-/e-imzo-manager/package.nix
+++ b/pkgs/by-name/e-/e-imzo-manager/package.nix
@@ -22,18 +22,18 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "e-imzo-manager";
-  version = "1.1.0";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "xinux-org";
     repo = "e-imzo-manager";
     tag = finalAttrs.version;
-    hash = "sha256-8olOo67dxanmUj+NcGwGs7rnpZRMlPjNi28UIEf/Azg=";
+    hash = "sha256-LX13zdwjlV99NziEP7PoJH8yxPV1gVQQH/L0VkuRLD4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-K9crHcYCDRknK53bB6NH5TnsU9dpgWbPqSWhFvnAWa8=";
+    hash = "sha256-qnwAJ0gRzIxEkkDeNqiYMB+Dvth4MugUIe9sv7c46/E=";
   };
 
   strictDeps = true;
