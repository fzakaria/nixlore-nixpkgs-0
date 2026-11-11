From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.atom: 0.13.0 -> 0.14.1
Date: Wed, 11 Nov 2026 11:47:24 +0000
Message-ID: <586684.patch.c1f66b26ad09@nixpkgs.nixlore.dev>
In-Reply-To: <586684@nixpkgs.nixlore.dev>
References: <586684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586684/commits/c1f66b26ad0970d3430ddcdcb51aa356c88350dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/atom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atom/default.nix b/pkgs/development/python-modules/atom/default.nix
index a5f11fe20cd1..d3afce7e3af2 100644
--- a/pkgs/development/python-modules/atom/default.nix
+++ b/pkgs/development/python-modules/atom/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "atom";
-  version = "0.13.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nucleic";
     repo = "atom";
     tag = finalAttrs.version;
-    hash = "sha256-AwrzCd0kRiEeWnh5ywMYzFmcqzlOpiknfu17gQRU8hg=";
+    hash = "sha256-hktKA57ZT4HSRTtqqnznkGWBJJUPHu4mzlrRFO6FrjI=";
   };
 
   build-system = [ setuptools-scm ];
