From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golazo: 0.26.0 -> 0.33.0
Date: Fri, 02 Oct 2026 21:25:37 +0000
Message-ID: <569590.patch.df5d11949478@nixpkgs.nixlore.dev>
In-Reply-To: <569590@nixpkgs.nixlore.dev>
References: <569590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569590/commits/df5d119494788caa7ae54b7164e0e88f9182390d
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update hash

updated go vendor hash
---
 pkgs/by-name/go/golazo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index 99506cefaecb..d3c1234a572b 100644
--- a/pkgs/by-name/go/golazo/package.nix
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -8,16 +8,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "golazo";
-  version = "0.26.0";
+  version = "0.33.0";
 
   src = fetchFromGitHub {
     owner = "0xjuanma";
     repo = "golazo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g9JPPP/pZ65Jgq2hXYzRynhZebF7s2ZTNU4Ca1Iu5uc=";
+    hash = "sha256-8aP0cfVNC/F+DCWfilMpqRZ53TbA/juZrdRcufqWNXE=";
   };
 
-  vendorHash = "sha256-M2gfqU5rOfuiVSZnH/Dr8OVmDhyU2jYkgW7RuIUTd+E=";
+  vendorHash = "sha256-m0h/pgcom/P6NdHvuhhiAhw1kQqV+JHM7Tb8AJ37eD8=";
 
   subPackages = [ "." ];
 
