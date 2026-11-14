From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyenphase: 4.4.1 -> 6.1.0
Date: Sat, 14 Nov 2026 08:14:18 +0000
Message-ID: <588012.patch.bb632c22c82f@nixpkgs.nixlore.dev>
In-Reply-To: <588012@nixpkgs.nixlore.dev>
References: <588012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588012/commits/bb632c22c82f26290bc729cd860eefeed85fe6b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyenphase/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyenphase/default.nix b/pkgs/development/python-modules/pyenphase/default.nix
index 563c5bb563b8..28a71ff6b2c9 100644
--- a/pkgs/development/python-modules/pyenphase/default.nix
+++ b/pkgs/development/python-modules/pyenphase/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyenphase";
-  version = "4.4.1";
+  version = "6.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyenphase";
     repo = "pyenphase";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t0QIBYzBSOn7QmOJKTPDunjFGalHpohTZwskbUEQDY8=";
+    hash = "sha256-q4jlwYbiLPDnyZRYMwgf3i64zYTWVi6Nv/n4W6fWzMA=";
   };
 
   pythonRelaxDeps = [ "tenacity" ];
