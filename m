From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ntfy-sh: 2.28.0 -> 2.29.0
Date: Fri, 09 Oct 2026 20:19:20 +0000
Message-ID: <572232.patch.ffcb39dbd3cc@nixpkgs.nixlore.dev>
In-Reply-To: <572232@nixpkgs.nixlore.dev>
References: <572232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572232/commits/ffcb39dbd3cc0f0aa3b5cd8cb26810114d87d329
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/binwiederhier/ntfy/releases/tag/v2.29.0
---
 pkgs/by-name/nt/ntfy-sh/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nt/ntfy-sh/package.nix b/pkgs/by-name/nt/ntfy-sh/package.nix
index 2d08f2479cb9..c3f5dbae98ec 100644
--- a/pkgs/by-name/nt/ntfy-sh/package.nix
+++ b/pkgs/by-name/nt/ntfy-sh/package.nix
@@ -18,7 +18,7 @@ buildGoModule (
     ui = buildNpmPackage {
       inherit (finalAttrs) src version;
       pname = "ntfy-sh-ui";
-      npmDepsHash = "sha256-zRlNgBXtOXoXF7URoDQlKWNMwqeGhW9hx/EcKRKBD/0=";
+      npmDepsHash = "sha256-FZi4uIwbEMg/SA0rdnuQwMIOrGWlJ9z45BRQfESFiWU=";
 
       prePatch = ''
         cd web/
@@ -38,16 +38,16 @@ buildGoModule (
   in
   {
     pname = "ntfy-sh";
-    version = "2.28.0";
+    version = "2.29.0";
 
     src = fetchFromGitHub {
       owner = "binwiederhier";
       repo = "ntfy";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-Xlo0iuVd122kPpxK7aL4RBnR9gHLIpGj2nQSlBmMjYc=";
+      hash = "sha256-OFDR5D7IdymLyw49KW6uXdgqVW3tq2fFw9Hj5LPpPWk=";
     };
 
-    vendorHash = "sha256-+o1H3ok2B3zB0MxB5Vc7t69j2LOccyBHLVJSLcR9qFM=";
+    vendorHash = "sha256-cqV/eBj/GfBeFoOnXKagO28kU14dWQnHUXepw0SvfT8=";
 
     doCheck = false;
 
