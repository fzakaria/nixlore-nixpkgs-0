From: "kaynetik" <aleksandar@nesovic.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/17] croc: 10.4.5 -> 10.4.6
Date: Sat, 31 Oct 2026 14:49:28 +0000
Message-ID: <581426.patch.6e4df412e78d@nixpkgs.nixlore.dev>
In-Reply-To: <581426@nixpkgs.nixlore.dev>
References: <581426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581426/commits/6e4df412e78d236856ccdc85847e039c5da01854
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 10.4.5 source hash mismatched after upstream moved the `v10.4.5`` tag
(reported in #537047). Bumping to 10.4.6 rather than re-pinning the
moved tag pulls the resume fix (schollz/croc#1144) and avoids depending
on a tag whose contents already proved unstable.

Signed-off-by: kaynetik <aleksandar@nesovic.dev>
(cherry picked from commit dcb7cfb34a1d568698f1729bfdcbb53e1e91dcbb)
---
 pkgs/by-name/cr/croc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/croc/package.nix b/pkgs/by-name/cr/croc/package.nix
index e59ae45261e8..bf7b88f1ede5 100644
--- a/pkgs/by-name/cr/croc/package.nix
+++ b/pkgs/by-name/cr/croc/package.nix
@@ -11,16 +11,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "croc";
-  version = "10.4.5";
+  version = "10.4.6";
 
   src = fetchFromGitHub {
     owner = "schollz";
     repo = "croc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-EbOjLR9xQMY2D+roK/Fv1so5FZwZ2RmNetLxq0WIw2g=";
+    hash = "sha256-+KG1PHUymeoAj92UAn/sitQF6xC1xwl+cdisxy2ZtPs=";
   };
 
-  vendorHash = "sha256-SVljsV7xxVVQsn1ii4ShnFVFQDAFSZJe14HJ/6TQi7c=";
+  vendorHash = "sha256-rwGunSDIgetBsk97LxQz0WHpzMDMMESHC1OhBWRuVjI=";
 
   subPackages = [ "." ];
 
