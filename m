From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oci-cli: 3.82.0 -> 3.84.0
Date: Wed, 27 May 2026 12:20:30 +0000
Message-ID: <524819.patch.988d9fa64b31@nixpkgs.nixlore.dev>
In-Reply-To: <524819@nixpkgs.nixlore.dev>
References: <524819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524819/commits/988d9fa64b3170598d0cb60d0df7cb58cb735d77
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/oracle/oci-cli/compare/refs/tags/v3.82.0...refs/tags/v3.84.0
https://github.com/oracle/oci-cli/releases/tag/v3.84.0
---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index e0203d2097f3..d791a37f68ee 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -31,14 +31,14 @@ in
 
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
-  version = "3.82.0";
+  version = "3.84.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zOxtFJ+gCTD6PpFUBIFzgrRfj4A6MEcI6H084XZvvy0=";
+    hash = "sha256-YIr0PX+qw+0bnBr8UcFlQ/m1u0yPDtX4nSRuGIjOdbY=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
