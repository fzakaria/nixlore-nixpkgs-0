From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastcore: 1.11.0 -> 1.12.4
Date: Sun, 11 Jan 2026 11:20:16 +0000
Message-ID: <478992.patch.7ce6deb4c44d@nixpkgs.nixlore.dev>
In-Reply-To: <478992@nixpkgs.nixlore.dev>
References: <478992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478992/commits/7ce6deb4c44d4409abb30023eb7eef61129957ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fastcore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fastcore/default.nix b/pkgs/development/python-modules/fastcore/default.nix
index be09243c89fd..950850e32c18 100644
--- a/pkgs/development/python-modules/fastcore/default.nix
+++ b/pkgs/development/python-modules/fastcore/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "fastcore";
-  version = "1.11.0";
+  version = "1.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastai";
     repo = "fastcore";
     tag = version;
-    hash = "sha256-mzOarqm7ng4Jz+z5CNjmff8j0wfNGSYjR2LNhtRfmhc=";
+    hash = "sha256-UJa5Q/+q7oFC1L7LoMn1Qe35CZUdqjstlDcOp9FpqGs=";
   };
 
   build-system = [ setuptools ];
