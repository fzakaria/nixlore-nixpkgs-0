From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.freud-analysis: 3.5.0 -> 3.6.1
Date: Tue, 10 Nov 2026 01:58:53 +0000
Message-ID: <585853.patch.d0089e2bd0e2@nixpkgs.nixlore.dev>
In-Reply-To: <585853@nixpkgs.nixlore.dev>
References: <585853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585853/commits/d0089e2bd0e217824172b8994cf913d3b3611ac6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/freud-analysis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/freud-analysis/default.nix b/pkgs/development/python-modules/freud-analysis/default.nix
index de2b2575c07d..6c752be4d0ad 100644
--- a/pkgs/development/python-modules/freud-analysis/default.nix
+++ b/pkgs/development/python-modules/freud-analysis/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "freud-analysis";
-  version = "3.5.0";
+  version = "3.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     repo = "freud";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-NRI3cv3yQxAwkGxh0CFYEERNkjP51Z58vtCV9GlIESY=";
+    hash = "sha256-CkEV8Qd3+bo0a4IxMP6WnTu3FahS9XqPaCMoGOhy5gk=";
   };
 
   # Because we prefer to not `leaveDotGit`, we need to fool upstream into
