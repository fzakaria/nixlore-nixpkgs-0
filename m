From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cyipopt: 1.5.0 -> 1.6.1
Date: Fri, 15 Aug 2025 20:41:16 +0000
Message-ID: <434068.patch.c03ebf6c3139@nixpkgs.nixlore.dev>
In-Reply-To: <434068@nixpkgs.nixlore.dev>
References: <434068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434068/commits/c03ebf6c31396f8579303b0a36c4403955303bec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cyipopt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cyipopt/default.nix b/pkgs/development/python-modules/cyipopt/default.nix
index da1c8b8f88a0..80035f189809 100644
--- a/pkgs/development/python-modules/cyipopt/default.nix
+++ b/pkgs/development/python-modules/cyipopt/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "cyipopt";
-  version = "1.5.0";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mechmotum";
     repo = "cyipopt";
     tag = "v${version}";
-    hash = "sha256-ddiSCVzywlCeeVbRJg2wxKIlAVlZw9Js95IbEDqhh5Q=";
+    hash = "sha256-feGGAwhNw+xZrSsag2W5nruQWAC6NP9k4F0X9EjaRTg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   meta = {
     description = "Cython interface for the interior point optimzer IPOPT";
     homepage = "https://github.com/mechmotum/cyipopt";
-    changelog = "https://github.com/mechmotum/cyipopt/blob/${src.rev}/CHANGELOG.rst";
+    changelog = "https://github.com/mechmotum/cyipopt/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.epl20;
     maintainers = with lib.maintainers; [ nim65s ];
   };
