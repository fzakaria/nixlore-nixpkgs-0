From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gitpython: 3.1.62 -> 3.2.1
Date: Sun, 08 Nov 2026 23:50:31 +0000
Message-ID: <585186.patch.eec26af6960e@nixpkgs.nixlore.dev>
In-Reply-To: <585186@nixpkgs.nixlore.dev>
References: <585186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585186/commits/eec26af6960ee5408836a9059fce168284e278e1
X-GitHub-Login: nixpkgs-ci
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

(cherry picked from commit 240a51bb1327d5fe962fd41f8b19ff063a3ba8a5)
---
 pkgs/development/python-modules/gitpython/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gitpython/default.nix b/pkgs/development/python-modules/gitpython/default.nix
index 6af9bc013850..8eed74eee055 100644
--- a/pkgs/development/python-modules/gitpython/default.nix
+++ b/pkgs/development/python-modules/gitpython/default.nix
@@ -10,14 +10,14 @@
 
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
