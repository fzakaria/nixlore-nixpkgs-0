From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flatten-dict: 0.5.0 -> 0.6.0
Date: Mon, 16 Nov 2026 20:35:36 +0000
Message-ID: <589162.patch.badc97bc1e48@nixpkgs.nixlore.dev>
In-Reply-To: <589162@nixpkgs.nixlore.dev>
References: <589162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589162/commits/badc97bc1e48293ab65adfab818e001e988942bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flatten-dict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flatten-dict/default.nix b/pkgs/development/python-modules/flatten-dict/default.nix
index 872e3dd75700..63aaa36f8089 100644
--- a/pkgs/development/python-modules/flatten-dict/default.nix
+++ b/pkgs/development/python-modules/flatten-dict/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "flatten-dict";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ianlini";
     repo = "flatten-dict";
     tag = finalAttrs.version;
-    hash = "sha256-wzCuTnLOOeybhBPcyyPNPKWoJBHwaKkmARTzlg87wtU=";
+    hash = "sha256-hsbRkgq7VaXtKuXdsCNV6mAe1V4RNB9PJOPx0MWiwMA=";
   };
 
   build-system = [ poetry-core ];
