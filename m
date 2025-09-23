From: "osbm" <osbm@osbm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.datasets: 4.0.0 -> 4.1.1
Date: Tue, 23 Sep 2025 10:19:14 +0000
Message-ID: <445491.patch.d91aadb00116@nixpkgs.nixlore.dev>
In-Reply-To: <445491@nixpkgs.nixlore.dev>
References: <445491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445491/commits/d91aadb00116782601c5c2810717ab9d78b42002
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/datasets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/datasets/default.nix b/pkgs/development/python-modules/datasets/default.nix
index 7986fe8ff6bb..ab874df32d3f 100644
--- a/pkgs/development/python-modules/datasets/default.nix
+++ b/pkgs/development/python-modules/datasets/default.nix
@@ -19,14 +19,14 @@
 }:
 buildPythonPackage rec {
   pname = "datasets";
-  version = "4.0.0";
+  version = "4.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "datasets";
     tag = version;
-    hash = "sha256-Cr25PgLNGX/KcFZE5h1oiaDW9J50ccMqA5z3q4sITus=";
+    hash = "sha256-1qcKx1qs8XvqI4Kygsal1C+Ir6Vbg8OU8D6d+LUebyY=";
   };
 
   build-system = [
