From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.brax: 0.14.0 -> 0.14.1
Date: Sun, 15 Feb 2026 21:31:20 +0000
Message-ID: <490835.patch.8f834562d808@nixpkgs.nixlore.dev>
In-Reply-To: <490835@nixpkgs.nixlore.dev>
References: <490835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490835/commits/8f834562d808c06d892b2b9adbc107453918d933
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/brax/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/brax/default.nix b/pkgs/development/python-modules/brax/default.nix
index f5089aa16ece..ceb98d36be79 100644
--- a/pkgs/development/python-modules/brax/default.nix
+++ b/pkgs/development/python-modules/brax/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage rec {
   pname = "brax";
-  version = "0.14.0";
+  version = "0.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "brax";
     tag = "v${version}";
-    hash = "sha256-CkRXEYtlP8IhEZ7lVnpxlwiyLdICAfILwHfRUfuub08=";
+    hash = "sha256-08t5hYG9aAY1Adp2QO9vmkcH0fH09Dr213pfvdhAaGY=";
   };
 
   build-system = [
