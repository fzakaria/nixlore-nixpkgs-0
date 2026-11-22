From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: 3.96.0 -> 3.96.3
Date: Sun, 22 Nov 2026 07:57:04 +0000
Message-ID: <591628.patch.148437790a7b@nixpkgs.nixlore.dev>
In-Reply-To: <591628@nixpkgs.nixlore.dev>
References: <591628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591628/commits/148437790a7b94f31e603c241f9572ccdeb68dc6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index 5a1dca267ef9..9907f7ba4628 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -31,14 +31,14 @@ in
 
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
-  version = "3.96.0";
+  version = "3.96.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JOs3CuLbiRXQa31co+nGnYE87cxlo0bW/wCpHuBsmhs=";
+    hash = "sha256-g67Va3visPM/ermQIWPtYrvJ4+u9tc9TMd3g7EVVQdo=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
