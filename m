From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psutil: 7.2.1 -> 7.2.2
Date: Fri, 03 Apr 2026 22:59:42 +0000
Message-ID: <506431.patch.fd62137765c8@nixpkgs.nixlore.dev>
In-Reply-To: <506431@nixpkgs.nixlore.dev>
References: <506431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506431/commits/fd62137765c805330e5e44c1f41b8e6b3da5c480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/giampaolo/psutil/compare/release-7.2.1...release-7.2.2

Changelog: https://github.com/giampaolo/psutil/blob/release-7.2.2/HISTORY.rst
---
 pkgs/development/python-modules/psutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index e78a124b749f..d1ab8e98969c 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "psutil";
-  version = "7.2.1";
+  version = "7.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "giampaolo";
     repo = "psutil";
     tag = "release-${version}";
-    hash = "sha256-HGIFf7E356o0OcgLOPjACmrPXneQt/8IhzyudKKuLdg=";
+    hash = "sha256-plBv24QgNzmVMV2lFxCbNwHKtd620thJayWdjs4estw=";
   };
 
   postPatch = ''
