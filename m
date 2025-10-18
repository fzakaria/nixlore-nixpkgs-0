From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: 0.7.15 -> 0.7.18
Date: Sat, 18 Oct 2025 18:47:42 +0000
Message-ID: <453294.patch.211dc936dde5@nixpkgs.nixlore.dev>
In-Reply-To: <453294@nixpkgs.nixlore.dev>
References: <453294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453294/commits/211dc936dde50c100027cc4e1f8cc2f46f58826f
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Davidyz/VectorCode/compare/0.7.15...0.7.18
---
 pkgs/by-name/ve/vectorcode/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 33c580bf5c76..12b02e55615a 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -93,14 +93,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "vectorcode";
-  version = "0.7.15";
+  version = "0.7.18";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Davidyz";
     repo = "VectorCode";
     tag = version;
-    hash = "sha256-YRvJVdNZLmNongYEy06QPsmJkPvmg7cucjLJY05yD54=";
+    hash = "sha256-xtFSERuXivdqY5XT/JJ4lZ1HgGTAE+DGV7pxH1163ZQ=";
   };
 
   build-system = with python.pkgs; [
@@ -184,6 +184,7 @@ python.pkgs.buildPythonApplication rec {
 
   disabledTests = [
     # Require internet access
+    "test_build_query_results_chunk_mode_success"
     "test_chunked_add"
     "test_chunked_add_empty_file"
     "test_chunked_add_truncated"
