From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotmplfmt-hugo: 0.4.1 -> 0.5.0
Date: Wed, 23 Sep 2026 17:05:05 +0000
Message-ID: <566265.patch.ba0ebd61d3d2@nixpkgs.nixlore.dev>
In-Reply-To: <566265@nixpkgs.nixlore.dev>
References: <566265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566265/commits/ba0ebd61d3d211d578c9501f6fa432c935709e4d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotmplfmt-hugo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotmplfmt-hugo/package.nix b/pkgs/by-name/go/gotmplfmt-hugo/package.nix
index 5d19e545ad32..ef02ccbad01e 100644
--- a/pkgs/by-name/go/gotmplfmt-hugo/package.nix
+++ b/pkgs/by-name/go/gotmplfmt-hugo/package.nix
@@ -9,14 +9,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotmplfmt-hugo";
-  version = "0.4.1";
+  version = "0.5.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "gohugoio";
     repo = "gotmplfmt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z+Qsg0QWWU4+QZrMg61W5bLRm8Ps5b6IsJdUNoYqJFA=";
+    hash = "sha256-1DZ25DEdpdfHgkTixtldiiTGFhO5wik6YTsRHstEje8=";
     # populate values that require us to use git. By doing this in postFetch we
     # can delete .git afterwards and maintain better reproducibility of the src.
     leaveDotGit = true;
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     '';
   };
 
-  vendorHash = "sha256-OEXvKQ/dBxhz6/pbQNDYIjBf3O0x36ZE3Se/FqEgYRg=";
+  vendorHash = "sha256-swFaZPk1WqSDXPnBz8atMT3YTucGRsQ9XX5iXOPiPS0=";
 
   ldflags = [
     "-s"
