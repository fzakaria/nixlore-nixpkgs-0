From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nab: 0.0.21 -> 0.0.22
Date: Fri, 23 Oct 2026 02:05:34 +0000
Message-ID: <577622.patch.98de062cbf5e@nixpkgs.nixlore.dev>
In-Reply-To: <577622@nixpkgs.nixlore.dev>
References: <577622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577622/commits/98de062cbf5ec0e181b5d9bf6b90a65c6eb05433
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/notatallshaw/nab/releases/tag/v0.0.22
---
 pkgs/development/python-modules/nab/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nab/default.nix b/pkgs/development/python-modules/nab/default.nix
index 54ea9e23faee..c65242138989 100644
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
