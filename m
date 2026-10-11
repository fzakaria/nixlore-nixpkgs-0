From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-misc: 0.5.2 -> 0.5.3
Date: Sun, 11 Oct 2026 02:21:05 +0000
Message-ID: <572663.patch.678c00766d00@nixpkgs.nixlore.dev>
In-Reply-To: <572663@nixpkgs.nixlore.dev>
References: <572663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572663/commits/678c00766d0098a87c88715cacf8f9e60a4d6c17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-misc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-misc/default.nix b/pkgs/development/python-modules/scikit-misc/default.nix
index b8c124b57d9a..c3db27a61b23 100644
--- a/pkgs/development/python-modules/scikit-misc/default.nix
+++ b/pkgs/development/python-modules/scikit-misc/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "scikit-misc";
-  version = "0.5.2";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "has2k1";
     repo = "scikit-misc";
     tag = "v${version}";
-    hash = "sha256-G0zK13upo0tPd8x87X8cTBKWK63E5JPmAr1IVEijtaw=";
+    hash = "sha256-m4yo+aTx1++SeaugkZIPJ3VKlVIv33rSeoGvUEdUnnU=";
   };
 
   postPatch = ''
