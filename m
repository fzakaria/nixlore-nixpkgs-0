From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amaranth-soc: 0.1a-unstable-2026-02-24 -> 0.1a-unstable-2026-03-03
Date: Sat, 07 Mar 2026 06:58:12 +0000
Message-ID: <497464.patch.0bdec4fe162f@nixpkgs.nixlore.dev>
In-Reply-To: <497464@nixpkgs.nixlore.dev>
References: <497464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497464/commits/0bdec4fe162f3334176eb2eae8c3bfdb359490e8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/amaranth-soc/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/amaranth-soc/default.nix b/pkgs/development/python-modules/amaranth-soc/default.nix
index c6c00ed1ee69..46bed2e857c5 100644
--- a/pkgs/development/python-modules/amaranth-soc/default.nix
+++ b/pkgs/development/python-modules/amaranth-soc/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "amaranth-soc";
-  version = "0.1a-unstable-2026-02-24";
+  version = "0.1a-unstable-2026-03-03";
   pyproject = true;
   # from `pdm show`
   realVersion =
@@ -22,8 +22,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "amaranth-lang";
     repo = "amaranth-soc";
-    rev = "a585f4c6465c220076bfb029c5d991761a9ae128";
-    hash = "sha256-h/+/qsktufQBYlVdBmWIPH1sqQzxsaPCW9bRZRNqCD0=";
+    rev = "99d0837fd44ddaeacd9d81db6a6c5087b41ea998";
+    hash = "sha256-eQqsshIyu70XkYqTREGQ/HnOOIMJSG6STHSLJTNUcfs=";
   };
 
   build-system = [ pdm-backend ];
