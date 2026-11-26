From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lastversion: 3.6.19 -> 3.6.20
Date: Thu, 26 Nov 2026 01:29:37 +0000
Message-ID: <593382.patch.b464c0f80207@nixpkgs.nixlore.dev>
In-Reply-To: <593382@nixpkgs.nixlore.dev>
References: <593382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593382/commits/b464c0f80207c67d3469704ef048ed9f6639937e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lastversion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lastversion/default.nix b/pkgs/development/python-modules/lastversion/default.nix
index a1974ecfbdeb..24133e4fbe35 100644
--- a/pkgs/development/python-modules/lastversion/default.nix
+++ b/pkgs/development/python-modules/lastversion/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "lastversion";
-  version = "3.6.19";
+  version = "3.6.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dvershinin";
     repo = "lastversion";
     tag = "v${version}";
-    hash = "sha256-yANRwqrD9GVTBvvgj5i9VTmUOubQvMFVHF3s/Oci64A=";
+    hash = "sha256-u/d7EvwJRSE0opfRGPEwoOvIx9YNqAVbdLrj6oB2Sro=";
   };
 
   build-system = [ setuptools ];
