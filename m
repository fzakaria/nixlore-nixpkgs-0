From: "Adib Hanna" <adibhanna@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] zennotes-desktop: 2.31.0 -> 2.32.0
Date: Thu, 20 Aug 2026 16:54:20 +0000
Message-ID: <554739.patch.a9c874c3ce85@nixpkgs.nixlore.dev>
In-Reply-To: <554739@nixpkgs.nixlore.dev>
References: <554739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554739/commits/a9c874c3ce854ac64843340073c0599a9fd3f8bc
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zennotes-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
index ca3a3eaa200e..214a1f35ba39 100644
--- a/pkgs/by-name/ze/zennotes-desktop/package.nix
+++ b/pkgs/by-name/ze/zennotes-desktop/package.nix
@@ -13,14 +13,14 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "zennotes-desktop";
-  version = "2.31.0";
-  npmDepsHash = "sha256-3PvR/WcQj3Eu0qr4o+MNY+rH5SIAgLVhbHk14vzjX/Q=";
+  version = "2.32.0";
+  npmDepsHash = "sha256-81wERwkfhsOfPGjaXVvCUTZUmhyUx3RtgJhiXW6GgcI=";
 
   src = fetchFromGitHub {
     owner = "ZenNotes";
     repo = "zennotes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iptW9Pplvh8hGZcEXGAm1oC1y/5NOefbjHlYrft443o=";
+    hash = "sha256-idt/oQFRkl9Lybm4fss2KLSmF3F82tv/fkQAFWTYwpg=";
   };
 
   npmWorkspace = "apps/desktop";
