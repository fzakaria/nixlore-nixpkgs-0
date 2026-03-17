From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] oci-cli: 3.74.0 -> 3.76.0
Date: Tue, 17 Mar 2026 08:38:44 +0000
Message-ID: <500664.patch.bb913ad5207b@nixpkgs.nixlore.dev>
In-Reply-To: <500664@nixpkgs.nixlore.dev>
References: <500664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500664/commits/bb913ad5207b677e922a649201fed06a7cf33ca8
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index afa934a652cf..3153bacce25b 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -25,14 +25,14 @@ in
 
 py.pkgs.buildPythonApplication rec {
   pname = "oci-cli";
-  version = "3.74.0";
+  version = "3.76.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${version}";
-    hash = "sha256-s2mE3aE0QJqyvzD7eL7MoRBRopWFGUVFZ7d3pRwF7gA=";
+    hash = "sha256-3fmehq8jM9S2ICxD+4+bEEJqtn/bgV5UW3mveJl+Z7A=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
@@ -66,6 +66,8 @@ py.pkgs.buildPythonApplication rec {
     "prompt-toolkit"
     "pyOpenSSL"
     "terminaltables"
+    "certifi"
+    "pytz"
   ];
 
   # Propagating dependencies leaks them through $PYTHONPATH which causes issues
