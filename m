From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.lambda-term: 3.3.3 -> 3.4.1
Date: Mon, 06 Apr 2026 09:51:21 +0000
Message-ID: <507225.patch.103622fa1918@nixpkgs.nixlore.dev>
In-Reply-To: <507225@nixpkgs.nixlore.dev>
References: <507225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507225/commits/103622fa19180014bbf871f39973bd67403fceea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lambda-term/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lambda-term/default.nix b/pkgs/development/ocaml-modules/lambda-term/default.nix
index 0b4a63746990..3cd496fcf7a5 100644
--- a/pkgs/development/ocaml-modules/lambda-term/default.nix
+++ b/pkgs/development/ocaml-modules/lambda-term/default.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage (finalAttrs: {
   pname = "lambda-term";
-  version = "3.3.3";
+  version = "3.4.1";
 
   src = fetchFromGitHub {
     owner = "ocaml-community";
     repo = "lambda-term";
     tag = finalAttrs.version;
-    hash = "sha256-WAn3gTTHjfsEG5sLk3c1YHcyyzPUDzkcU+/fKBcGZFo=";
+    hash = "sha256-AjOJ1hcYIwc6wkk3SJ7eusVUd92aD6esjPmgHXkcC98=";
   };
 
   propagatedBuildInputs = [
