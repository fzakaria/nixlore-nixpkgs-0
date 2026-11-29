From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.prefect: 3.9.4 -> 3.9.5
Date: Sun, 29 Nov 2026 13:29:19 +0000
Message-ID: <595037.patch.04a4e6d06764@nixpkgs.nixlore.dev>
In-Reply-To: <595037@nixpkgs.nixlore.dev>
References: <595037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595037/commits/04a4e6d06764cc630384ff1ed3b153a43d769084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prefect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prefect/default.nix b/pkgs/development/python-modules/prefect/default.nix
index 0d57038db90a..197d426a3d7a 100644
--- a/pkgs/development/python-modules/prefect/default.nix
+++ b/pkgs/development/python-modules/prefect/default.nix
@@ -92,14 +92,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "prefect";
-  version = "3.9.4";
+  version = "3.9.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PrefectHQ";
     repo = "prefect";
     tag = finalAttrs.version;
-    hash = "sha256-t2VKhvFKlgAd/R6MNTtaNXRSv43mg5RGXIS2g5KNgwI=";
+    hash = "sha256-CXHpUx+BwiXRBkqPfTiiixqOHDkRhOdyL0x3JtRzzdY=";
   };
 
   postPatch = ''
