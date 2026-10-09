From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yarr: 2.9 -> 2.9-pre
Date: Fri, 09 Oct 2026 05:07:30 +0000
Message-ID: <571994.patch.efb85c087ca3@nixpkgs.nixlore.dev>
In-Reply-To: <571994@nixpkgs.nixlore.dev>
References: <571994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571994/commits/efb85c087ca3b8f08ddc2098fdac085c22e27908
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yarr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ya/yarr/package.nix b/pkgs/by-name/ya/yarr/package.nix
index c9b1d691303a..3c77fa2e41d0 100644
--- a/pkgs/by-name/ya/yarr/package.nix
+++ b/pkgs/by-name/ya/yarr/package.nix
@@ -11,13 +11,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "yarr";
-  version = "2.9";
+  version = "2.9-pre";
 
   src = fetchFromGitHub {
     owner = "nkanaev";
     repo = "yarr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NvYcl+i3JW18zjYUT1C+ksMJgUJQGP+90UhTQkZRhD4=";
+    hash = "sha256-+hRg11amom7m0PJifPgbUSd5ynVFbu2ebfguqyIR+iI=";
   };
 
   assets = buildNpmPackage {
