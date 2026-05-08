From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quil: 0.35.0 -> 0.36.0
Date: Fri, 08 May 2026 18:16:56 +0000
Message-ID: <518145.patch.8739f1caff9b@nixpkgs.nixlore.dev>
In-Reply-To: <518145@nixpkgs.nixlore.dev>
References: <518145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518145/commits/8739f1caff9b5a631b0daf4e903d26107d8c3005
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/quil/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/quil/default.nix b/pkgs/development/python-modules/quil/default.nix
index 575b62ec9621..313da2f7eba5 100644
--- a/pkgs/development/python-modules/quil/default.nix
+++ b/pkgs/development/python-modules/quil/default.nix
@@ -10,19 +10,19 @@
 
 buildPythonPackage rec {
   pname = "quil";
-  version = "0.35.0";
+  version = "0.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rigetti";
     repo = "quil-rs";
     tag = "quil-rs/v${version}";
-    hash = "sha256-QWW8+cup81eyedDTU3jgslNanaj0+D2jI5XQMS3ZUIo=";
+    hash = "sha256-BaetYkdJ9iv79Q39TuSrU/JBFjqj+fZocIGAgGBXOL8=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-cIWnTuxoFqkl+0W6NH9DwNokq7RKdNggFLwPYgkbHho=";
+    hash = "sha256-LzPa9HvkzWjR6nwTpUEqcj1QntpYM8yN1zypGH8tIyU=";
   };
 
   buildAndTestSubdir = "quil-rs";
