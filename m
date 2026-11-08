From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docx2python: 3.7.1 -> 3.7.2
Date: Sun, 08 Nov 2026 23:31:07 +0000
Message-ID: <585178.patch.0d2d82cf7367@nixpkgs.nixlore.dev>
In-Reply-To: <585178@nixpkgs.nixlore.dev>
References: <585178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585178/commits/0d2d82cf7367e92afb63b19ed32e108229bb8e79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docx2python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docx2python/default.nix b/pkgs/development/python-modules/docx2python/default.nix
index b55f25b6331f..926ad485936c 100644
--- a/pkgs/development/python-modules/docx2python/default.nix
+++ b/pkgs/development/python-modules/docx2python/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docx2python";
-  version = "3.7.1";
+  version = "3.7.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ShayHill";
     repo = "docx2python";
     tag = finalAttrs.version;
-    hash = "sha256-ctMx5UpQr8QEzB0+CahmGN2PdbFrEzoJ4Tu8LGi3GMM=";
+    hash = "sha256-mKaRDaVYAeO68Jxz/SklV7hVP+LYd0MPdqyer4LQvGg=";
   };
 
   postPatch = ''
