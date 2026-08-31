From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lingva: 5.0.6 -> 5.0.7
Date: Mon, 31 Aug 2026 08:37:19 +0000
Message-ID: <558295.patch.dbd8fef2f976@nixpkgs.nixlore.dev>
In-Reply-To: <558295@nixpkgs.nixlore.dev>
References: <558295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558295/commits/dbd8fef2f97665ab078131fef42c5b2e13bb2f8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lingva/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lingva/default.nix b/pkgs/development/python-modules/lingva/default.nix
index 16e1ed35b3f1..90ac02f28934 100644
--- a/pkgs/development/python-modules/lingva/default.nix
+++ b/pkgs/development/python-modules/lingva/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "lingva";
-  version = "5.0.6";
+  version = "5.0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vacanza";
     repo = "lingva";
     tag = "v${version}";
-    hash = "sha256-eGXUBSEO5n5WUENhJ+p5eKTdenBsONUWw1mDax7QcSA=";
+    hash = "sha256-jGdDXRNhgF3sy9clx9rg7T2rjYlH7UHm0QsN+HZV0Sk=";
   };
 
   build-system = [ setuptools ];
