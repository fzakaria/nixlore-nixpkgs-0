From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dedupe-pylbfgs: 0.2.0.16 -> 0.2.0.16-redux-redux-redux-redux-redux-redux
Date: Wed, 27 May 2026 15:11:19 +0000
Message-ID: <524885.patch.9beaef597c1a@nixpkgs.nixlore.dev>
In-Reply-To: <524885@nixpkgs.nixlore.dev>
References: <524885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524885/commits/9beaef597c1a584175f7a6bd5f283e6aeb4b00d5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dedupe-pylbfgs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dedupe-pylbfgs/default.nix b/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
index 738177ec8106..a1c6ebb685cc 100644
--- a/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
+++ b/pkgs/development/python-modules/dedupe-pylbfgs/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "dedupe-pylbfgs";
-  version = "0.2.0.16";
+  version = "0.2.0.16-redux-redux-redux-redux-redux-redux";
   pyproject = true;
 
   # NOTE: This is a fork of larsmans/pylbfgs maintained by dedupeio
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "dedupeio";
     repo = "pylbfgs";
     tag = version;
-    hash = "sha256-H416dgZQxyqsnhmlK5keW8cJWY6gea4mebVuP0IEVOU=";
+    hash = "sha256-6AF4J4xw0HSifRo8hX9dX9uWQhPSacrqU/2KAge2n9M=";
   };
 
   patches = [
