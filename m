From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go: add CPE identifier
Date: Tue, 01 Dec 2026 20:53:18 +0000
Message-ID: <596265.patch.4cb0bdd0d66b@nixpkgs.nixlore.dev>
In-Reply-To: <596265@nixpkgs.nixlore.dev>
References: <596265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596265/commits/4cb0bdd0d66bf3d6150b61feea62d776ab9355e2
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e55bd84ed68d2974009beded0660be25125f21dd)
---
 pkgs/development/compilers/go/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/go/generic.nix b/pkgs/development/compilers/go/generic.nix
index f9b6aec36897..3dfc314404ce 100644
--- a/pkgs/development/compilers/go/generic.nix
+++ b/pkgs/development/compilers/go/generic.nix
@@ -209,6 +209,7 @@ lib.extendMkDerivation {
           "powerpc64-linux"
         ];
         mainProgram = "go";
+        identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "golang" finalAttrs.version;
       };
     };
 }
