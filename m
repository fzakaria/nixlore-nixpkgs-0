From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.depyf: 0.19.0 -> 0.20.0
Date: Sat, 18 Oct 2025 09:29:27 +0000
Message-ID: <453171.patch.a7ed13eaddc2@nixpkgs.nixlore.dev>
In-Reply-To: <453171@nixpkgs.nixlore.dev>
References: <453171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453171/commits/a7ed13eaddc2e232799f5b17f0ac302d8108c09f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/depyf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/depyf/default.nix b/pkgs/development/python-modules/depyf/default.nix
index a59dec3ac9ff..dc29c21c2840 100644
--- a/pkgs/development/python-modules/depyf/default.nix
+++ b/pkgs/development/python-modules/depyf/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "depyf";
-  version = "0.19.0";
+  version = "0.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "thuml";
     repo = "depyf";
     tag = "v${version}";
-    hash = "sha256-AGM5Pm0hhqOX9CY7dFijZLqhWmY7xnmKWakh4MUtOMs=";
+    hash = "sha256-GFNlJeD7Nyxr7Ya3aSA6+0AZJSaeDyqXYPEsvhPN1wg=";
   };
 
   # don't try to read git commit
