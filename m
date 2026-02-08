From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages: fix mismerge
Date: Sun, 08 Feb 2026 18:01:58 +0000
Message-ID: <488406.patch.0c1b9db071e5@nixpkgs.nixlore.dev>
In-Reply-To: <488406@nixpkgs.nixlore.dev>
References: <488406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488406/commits/0c1b9db071e5d01e6126012a53168aee26504611
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2a01f1185167..8b5137a5bcdc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6573,8 +6573,6 @@ self: super: with self; {
 
   graphemeu = callPackage ../development/python-modules/graphemeu { };
 
-  graphemeu = callPackage ../development/python-modules/graphemeu { };
-
   graphene = callPackage ../development/python-modules/graphene { };
 
   graphene-django = callPackage ../development/python-modules/graphene-django { };
