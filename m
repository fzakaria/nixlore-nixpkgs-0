From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: 3.96.3 -> 3.97.1
Date: Wed, 02 Dec 2026 09:34:16 +0000
Message-ID: <596521.patch.63874d491373@nixpkgs.nixlore.dev>
In-Reply-To: <596521@nixpkgs.nixlore.dev>
References: <596521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596521/commits/63874d4913739db4a652be0e31fc84abec89667e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 9907f7ba4628..48b7378ef14b 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -31,14 +31,14 @@ in
 
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
-  version = "3.96.3";
+  version = "3.97.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-g67Va3visPM/ermQIWPtYrvJ4+u9tc9TMd3g7EVVQdo=";
+    hash = "sha256-uFtx2/nFnXLT0J4xPpnN7JG/cfe3ew+P3Fr7WL0/bMc=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
