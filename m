From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_{26,27}: add extra details for no_vendor_checks patch
Date: Fri, 06 Nov 2026 01:26:05 +0000
Message-ID: <583841.patch.efe077687c17@nixpkgs.nixlore.dev>
In-Reply-To: <583841@nixpkgs.nixlore.dev>
References: <583841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583841/commits/efe077687c175525463dd35a295cdb1c46f9cf3d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/go/1.26.nix | 2 ++
 pkgs/development/compilers/go/1.27.nix | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 74efd4d9e954..7293bae37fa6 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
       inherit tzdata;
     })
     ./remove-tools-1.11.patch
+    # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
+    # gomod2nix. ref. https://github.com/NixOS/nixpkgs/pull/109127 (patchfile in PR has more context)
     ./go_no_vendor_checks-1.26.patch
     ./go-env-go_ldso.patch
   ];
diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 05d99837fecd..8d3749e80741 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -61,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
       inherit tzdata;
     })
     ./remove-tools-1.11.patch
+    # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
+    # gomod2nix. ref. https://github.com/NixOS/nixpkgs/pull/109127 (patchfile in PR has more context)
     ./go_no_vendor_checks-1.27.patch
     ./go-env-go_ldso.patch
   ];
