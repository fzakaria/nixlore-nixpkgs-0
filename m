From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/98] python3Packages.inline-snapshot: 0.32.5 -> 0.34.2
Date: Thu, 13 Aug 2026 05:40:47 +0000
Message-ID: <552126.patch.e2da080c235f@nixpkgs.nixlore.dev>
In-Reply-To: <552126@nixpkgs.nixlore.dev>
References: <552126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552126/commits/e2da080c235ff6f53eab038152acfe167195025c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://redirect.github.com/15r10nk/inline-snapshot/blob/0.34.2/CHANGELOG.md
(cherry picked from commit 279d557d56951d86357c504a0b6c7a65e63fca09)
---
 pkgs/development/python-modules/inline-snapshot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/inline-snapshot/default.nix b/pkgs/development/python-modules/inline-snapshot/default.nix
index 56968ab958bb..fd694d13f53d 100644
--- a/pkgs/development/python-modules/inline-snapshot/default.nix
+++ b/pkgs/development/python-modules/inline-snapshot/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "inline-snapshot";
-  version = "0.32.5";
+  version = "0.34.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "15r10nk";
     repo = "inline-snapshot";
     tag = version;
-    hash = "sha256-xnooMIm0UiNOWrZ4JZwbpFzliGsTF7b1DAXi1fxMb30=";
+    hash = "sha256-4Uvc925/6RxJRHjP3SZaB7T+gqky5KlL9agHy/14Jd0=";
   };
 
   build-system = [ hatchling ];
