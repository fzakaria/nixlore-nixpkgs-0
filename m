From: "Jeffrey C. Ollie" <jeff@ocjtech.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umap: 3.4.0 -> 3.4.1
Date: Mon, 24 Nov 2025 20:08:22 +0000
Message-ID: <464684.patch.bdf5b3a411ee@nixpkgs.nixlore.dev>
In-Reply-To: <464684@nixpkgs.nixlore.dev>
References: <464684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464684/commits/bdf5b3a411ee67469db3366cf61345fe4535a62e
X-GitHub-Login: jcollie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/um/umap/package.nix b/pkgs/by-name/um/umap/package.nix
index a5122d2eb5f3..b39ff14d5cc9 100644
--- a/pkgs/by-name/um/umap/package.nix
+++ b/pkgs/by-name/um/umap/package.nix
@@ -19,14 +19,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "umap";
-  version = "3.4.0";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "umap-project";
     repo = "umap";
     rev = version;
-    hash = "sha256-7nOBcRj2b1UaGSFEslcMt04iJmKKwFQh8eP6aeeoQ7Y=";
+    hash = "sha256-hTIf3ipdreV1YIbVbbyYAprwG2e5b9zFtIchLduwVTc=";
   };
 
   build-system = [
