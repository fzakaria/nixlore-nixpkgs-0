From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.29.0 -> 2.30.0
Date: Thu, 15 Oct 2026 03:34:54 +0000
Message-ID: <574234.patch.8a98d6e2661b@nixpkgs.nixlore.dev>
In-Reply-To: <574234@nixpkgs.nixlore.dev>
References: <574234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574234/commits/8a98d6e2661b40d04165246b7d84bf54609e4f68
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/binwiederhier/ntfy/releases/tag/v2.30.0
---
 pkgs/by-name/nt/ntfy-sh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index c3f5dbae98ec..64d34bfe752d 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -18,7 +18,7 @@ buildGoModule (
     ui = buildNpmPackage {
       inherit (finalAttrs) src version;
       pname = "ntfy-sh-ui";
-      npmDepsHash = "sha256-FZi4uIwbEMg/SA0rdnuQwMIOrGWlJ9z45BRQfESFiWU=";
+      npmDepsHash = "sha256-qX3q7zPTcfyPfXCLILGGghbVp/CU7/eVYWvRYCewVGs=";
 
       prePatch = ''
         cd web/
@@ -38,16 +38,16 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.29.0";
+    version = "2.30.0";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-OFDR5D7IdymLyw49KW6uXdgqVW3tq2fFw9Hj5LPpPWk=";
+      hash = "sha256-ATAIbr0A0WsDcZjRGk56dnV1/qSh+X0dKs/vIyr2Y1A=";
     };
 
-    vendorHash = "sha256-cqV/eBj/GfBeFoOnXKagO28kU14dWQnHUXepw0SvfT8=";
+    vendorHash = "sha256-/F/rRKyg0rZUGNlAzefLjEcO47rCif4ZW51lBbFbjA8=";
 
     doCheck = false;
 
