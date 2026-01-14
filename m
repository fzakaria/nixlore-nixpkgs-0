From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lambda-term: 3.3.2 -> 3.3.3
Date: Wed, 14 Jan 2026 08:37:35 +0000
Message-ID: <479972.patch.30ddf0069970@nixpkgs.nixlore.dev>
In-Reply-To: <479972@nixpkgs.nixlore.dev>
References: <479972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479972/commits/30ddf0069970149f1301ec4ec0dff8462ba98a5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lambda-term/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lambda-term/default.nix b/pkgs/development/ocaml-modules/lambda-term/default.nix
index 6b5751f22636..04bcf1aee022 100644
--- a/pkgs/development/ocaml-modules/lambda-term/default.nix
+++ b/pkgs/development/ocaml-modules/lambda-term/default.nix
@@ -12,13 +12,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "lambda-term";
-  version = "3.3.2";
+  version = "3.3.3";
 
   src = fetchFromGitHub {
     owner = "ocaml-community";
     repo = "lambda-term";
     tag = finalAttrs.version;
-    hash = "sha256-T2DDpHqLar1sgmju0PLvhAZef5VzOpPWcFVhuZlPQmM=";
+    hash = "sha256-WAn3gTTHjfsEG5sLk3c1YHcyyzPUDzkcU+/fKBcGZFo=";
   };
 
   propagatedBuildInputs = [
