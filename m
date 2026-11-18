From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vunnel: 0.66.0 -> 0.67.0
Date: Wed, 18 Nov 2026 09:23:20 +0000
Message-ID: <589838.patch.19c6f2cff12b@nixpkgs.nixlore.dev>
In-Reply-To: <589838@nixpkgs.nixlore.dev>
References: <589838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589838/commits/19c6f2cff12bf72dfe3ac2735fec7d93f3511be7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/anchore/vunnel/compare/v0.66.0...v0.67.0

Changelog: https://github.com/anchore/vunnel/releases/tag/v0.67.0
---
 pkgs/by-name/vu/vunnel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vu/vunnel/package.nix b/pkgs/by-name/vu/vunnel/package.nix
index b8e5bab73624..e9e6503fd641 100644
--- a/pkgs/by-name/vu/vunnel/package.nix
+++ b/pkgs/by-name/vu/vunnel/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "vunnel";
-  version = "0.66.0";
+  version = "0.67.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "anchore";
     repo = "vunnel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jAWgh/M9ystJwkxjfpRiA4BzsaL/GiBOVO3K8j/DmF4=";
+    hash = "sha256-UgCMPrhW27IyK3bJYhYPzYCgrIVi6URJGclmMIqSDCI=";
     leaveDotGit = true;
   };
 
