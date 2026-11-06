From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gitpython: 3.1.62 -> 3.2.1
Date: Fri, 06 Nov 2026 14:35:00 +0000
Message-ID: <584034.patch.240a51bb1327@nixpkgs.nixlore.dev>
In-Reply-To: <584034@nixpkgs.nixlore.dev>
References: <584034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584034/commits/240a51bb1327d5fe962fd41f8b19ff063a3ba8a5
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/gitpython-developers/GitPython/blob/3.2.0/doc/source/changes.rst
https://github.com/gitpython-developers/GitPython/blob/3.2.1/doc/source/changes.rst

Fixes:
CVE-2026-110855 GHSA-fx3j-rwgx-fr94
CVE-2026-110856 GHSA-m64x-33q8-m5h7
CVE-2026-110857 GHSA-w8jc-g24h-crhw
CVE-2026-110858 GHSA-f9j4-qggq-h239
CVE-2026-110860 GHSA-gq48-pqfc-9p58
CVE-2026-114145 GHSA-83vg-56qc-22m7
GHSA-23mf-xhv8-69c2 (no CVE assigned)
---
 pkgs/development/python-modules/gitpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index 46d17423de2f..e90d830b1a62 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gitpython";
-  version = "3.1.62";
+  version = "3.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "gitpython-developers";
     repo = "GitPython";
     tag = finalAttrs.version;
-    hash = "sha256-g7qZSFFWAa7iJSn+HAxCTfNZfrYZsZRJGUIZGYQjoUI=";
+    hash = "sha256-LqHpvJLe5LqPca6FIH3NoOXVdV7LPojixg4sLPgLC8Q=";
   };
 
   postPatch = ''
