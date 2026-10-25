From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nab: 0.0.21 -> 0.0.22
Date: Sun, 25 Oct 2026 01:09:12 +0000
Message-ID: <578588.patch.c63b29c0eaee@nixpkgs.nixlore.dev>
In-Reply-To: <578588@nixpkgs.nixlore.dev>
References: <578588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578588/commits/c63b29c0eaee9e6613f393a3dd2b4f1557a4833c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nab/default.nix b/pkgs/development/python-modules/nab/default.nix
index 3342a0b589d3..4a29deca7807 100644
--- a/pkgs/development/python-modules/nab/default.nix
+++ b/pkgs/development/python-modules/nab/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nab";
-  version = "0.0.21";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "notatallshaw";
     repo = "nab";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1oxE/qJ0GAmkYcR1FJ5PXIwik5dpz2b9Q20prIbvwYU=";
+    hash = "sha256-72epflsXDGc+lmnYc+QE0UqCCP/2gsl4BCzdG6ktrs4=";
   };
 
   __darwinAllowLocalNetworking = true;
