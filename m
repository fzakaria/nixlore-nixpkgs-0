From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scikit-rf: 1.9.0 -> 2.1.0
Date: Wed, 04 Mar 2026 19:59:01 +0000
Message-ID: <496670.patch.4efd6596e9ff@nixpkgs.nixlore.dev>
In-Reply-To: <496670@nixpkgs.nixlore.dev>
References: <496670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496670/commits/4efd6596e9ff3a3fb4a0f49b06aa2442c9444b2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikit-rf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikit-rf/default.nix b/pkgs/development/python-modules/scikit-rf/default.nix
index e8494603680d..f844f98d6206 100644
--- a/pkgs/development/python-modules/scikit-rf/default.nix
+++ b/pkgs/development/python-modules/scikit-rf/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "scikit-rf";
-  version = "1.9.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "scikit-rf";
     repo = "scikit-rf";
     tag = "v${version}";
-    hash = "sha256-iOKTQOOJTsj6YIQaJVWFcp9HdUEj43aytpo7VzItxr8=";
+    hash = "sha256-S+vp+Pkt2tExS0UNrOAxM3thc32OjPivXmwoe+UhrEg=";
   };
 
   build-system = [ setuptools ];
