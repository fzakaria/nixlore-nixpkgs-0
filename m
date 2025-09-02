From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.latex2mathml: 3.78.0 -> 3.78.1
Date: Tue, 02 Sep 2025 01:58:55 +0000
Message-ID: <439394.patch.51a8eef0ecd0@nixpkgs.nixlore.dev>
In-Reply-To: <439394@nixpkgs.nixlore.dev>
References: <439394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439394/commits/51a8eef0ecd0749c165232c9eacf11b5ad158be8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/latex2mathml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/latex2mathml/default.nix b/pkgs/development/python-modules/latex2mathml/default.nix
index 790696697541..86a2a6451b66 100644
--- a/pkgs/development/python-modules/latex2mathml/default.nix
+++ b/pkgs/development/python-modules/latex2mathml/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "latex2mathml";
-  version = "3.78.0";
+  version = "3.78.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "roniemartinez";
     repo = "latex2mathml";
     tag = version;
-    hash = "sha256-FB1VM2z9y17q+6/wv4oTrhe/rD2QzdAc0VMbFmcrIAw=";
+    hash = "sha256-VhBq6KSiomFPue9yzYhU68gH+MkHovVi8VEEFi3yUZ8=";
   };
 
   build-system = [ poetry-core ];
