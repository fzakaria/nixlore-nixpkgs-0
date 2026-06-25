From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharing: 1.2.2 -> 1.4.0
Date: Thu, 25 Jun 2026 10:03:43 +0000
Message-ID: <535223.patch.280ed2fae9aa@nixpkgs.nixlore.dev>
In-Reply-To: <535223@nixpkgs.nixlore.dev>
References: <535223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535223/commits/280ed2fae9aab76e6e4c67c0dd52a762baf2fd6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharing/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/sharing/package.nix b/pkgs/by-name/sh/sharing/package.nix
index 185080b2c5da..baf8f6f9b830 100644
--- a/pkgs/by-name/sh/sharing/package.nix
+++ b/pkgs/by-name/sh/sharing/package.nix
@@ -6,16 +6,16 @@
 
 buildNpmPackage rec {
   pname = "sharing";
-  version = "1.2.2";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "parvardegr";
     repo = "sharing";
     rev = "v${version}";
-    hash = "sha256-y5tAbyRGxr6lagU/+pLBN0VIpk3+SzKyXOehQk6NW+M=";
+    hash = "sha256-JDL7LWo2HQGex93m7d37XCVTmcBHGnepMUgOGWoOpD4=";
   };
 
-  npmDepsHash = "sha256-2DwFkkoODDuLOxF63F1ywoXzjcMn/+H2ycRWlJlNcCI=";
+  npmDepsHash = "sha256-AvlEpO2ySkX7+Qr3Am9jB31E1iuW5MParv0zt50/ib0=";
 
   dontNpmBuild = true;
 
