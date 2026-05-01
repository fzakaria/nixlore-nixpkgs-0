From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joularjx: 2.9.0 -> 3.1.0
Date: Fri, 01 May 2026 08:20:07 +0000
Message-ID: <515340.patch.c3d0f465885c@nixpkgs.nixlore.dev>
In-Reply-To: <515340@nixpkgs.nixlore.dev>
References: <515340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515340/commits/c3d0f465885c1298a2a4e6ee8e90928557856f25
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joularjx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/jo/joularjx/package.nix b/pkgs/by-name/jo/joularjx/package.nix
index 0710781fa0aa..4233f4b861bc 100644
--- a/pkgs/by-name/jo/joularjx/package.nix
+++ b/pkgs/by-name/jo/joularjx/package.nix
@@ -8,18 +8,18 @@
 
 maven.buildMavenPackage rec {
   pname = "joularjx";
-  version = "2.9.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "joular";
     repo = "joularjx";
     rev = version;
-    hash = "sha256-/Drv6PVMmz3QNEu8zMokTKBZeYWMjuKczu18qKqNAx4=";
+    hash = "sha256-hr8a3Qr1LdFfGBLVJVkm6hhCW7knG4VpXj7nCtcptuU=";
   };
 
-  mvnHash = "sha256-TKHo0hZBjgBeUWYvbjF3MZ6Egp3qB2LGwWfrGrcVkOk=";
+  mvnHash = "sha256-3y39873pxlQD7d02sbVtZ2I/zcQtPZ30XrA2qY84EzA=";
 
-  mvnParameters = "-DskipTests";
+  mvnParameters = "-DskipTests -Dmaven.javadoc.skip=true";
 
   nativeBuildInputs = [ makeWrapper ];
 
