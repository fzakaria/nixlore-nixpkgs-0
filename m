From: "Rhydian Jenkins" <rhydz@mens.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] localstack: 4.9.2 -> 4.12.0
Date: Tue, 13 Jan 2026 15:14:58 +0000
Message-ID: <479717.patch.ad5d14f7c75b@nixpkgs.nixlore.dev>
In-Reply-To: <479717@nixpkgs.nixlore.dev>
References: <479717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479717/commits/ad5d14f7c75bd755de75d70695cbf9a4bc0deb45
X-GitHub-Login: RhydianJenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/localstack/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/localstack/package.nix b/pkgs/by-name/lo/localstack/package.nix
index b9e939aab4a5..9df1accc8263 100644
--- a/pkgs/by-name/lo/localstack/package.nix
+++ b/pkgs/by-name/lo/localstack/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "localstack";
-  version = "4.9.2";
+  version = "4.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "localstack";
     repo = "localstack";
     tag = "v${version}";
-    hash = "sha256-vyk86iuYI6dGUCtijauwT7p4hSWNXluz5cHHRm8zdOE=";
+    hash = "sha256-k5aIdfWm3Tvl/J0s1l0gTXJqnb4j5doJdIIaLLOJXg4=";
   };
 
   build-system = with python3.pkgs; [
@@ -23,6 +23,7 @@ python3.pkgs.buildPythonApplication rec {
 
   propagatedBuildInputs = with python3.pkgs; [
     apispec
+    asn1crypto
     boto3
     build
     cachetools
