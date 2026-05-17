From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.odc-stac: 0.5.2 -> .0.5.0
Date: Sun, 17 May 2026 19:12:15 +0000
Message-ID: <521346.patch.a2a5849bc58b@nixpkgs.nixlore.dev>
In-Reply-To: <521346@nixpkgs.nixlore.dev>
References: <521346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521346/commits/a2a5849bc58bbe0f5b3911ce318852a0278b0c5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odc-stac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odc-stac/default.nix b/pkgs/development/python-modules/odc-stac/default.nix
index e55ad75b3486..7a1be5d91684 100644
--- a/pkgs/development/python-modules/odc-stac/default.nix
+++ b/pkgs/development/python-modules/odc-stac/default.nix
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "odc-stac";
-  version = "0.5.2";
+  version = ".0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "opendatacube";
     repo = "odc-stac";
     tag = "v${version}";
-    hash = "sha256-OlqUFyysbteZ+Ek48+F4U0YLrTx624974O7DnnUuxag=";
+    hash = "sha256-1CKFIcBptbBDsOcRJMtrtw6usF4M75lDYtGml/71mKM=";
   };
 
   build-system = [ flit-core ];
