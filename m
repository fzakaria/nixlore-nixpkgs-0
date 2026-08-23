From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idescriptor: 0.6.1 -> 0.6.2
Date: Sun, 23 Aug 2026 05:39:02 +0000
Message-ID: <555627.patch.c831451b87ed@nixpkgs.nixlore.dev>
In-Reply-To: <555627@nixpkgs.nixlore.dev>
References: <555627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555627/commits/c831451b87ed4adc542ec64edd21aec5e8e0a41c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/idescriptor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/idescriptor/package.nix b/pkgs/by-name/id/idescriptor/package.nix
index 3f6464eeb4fe..dd710f154db3 100644
--- a/pkgs/by-name/id/idescriptor/package.nix
+++ b/pkgs/by-name/id/idescriptor/package.nix
@@ -46,19 +46,19 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "idescriptor";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "iDescriptor";
     repo = "iDescriptor";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d2edq6NMDf4wgvKi29S+LpxCxyunDTwMOm90WmB6O1Y=";
+    hash = "sha256-esvfwsWynH+E34m05/ZmV6byTwvkGbuwwNlVM9djxss=";
     fetchSubmodules = true;
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src;
-    hash = "sha256-QQcl/l6a4v75QE5xtOu8uWOyg0HD0juRyFl+s8GgEt4=";
+    hash = "sha256-PzXiX6gnTB3fh5LxEJDo3n4PbczjE3pDD3TygrMGG/8=";
   };
 
   buildFeatures = [ "package_manager" ];
