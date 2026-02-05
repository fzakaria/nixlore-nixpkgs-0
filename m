From: "wxt" <3264117476@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jenkins-job-builder: 6.4.1 -> 6.4.4
Date: Thu, 05 Feb 2026 09:11:11 +0000
Message-ID: <487173.patch.97a8ceb48bc6@nixpkgs.nixlore.dev>
In-Reply-To: <487173@nixpkgs.nixlore.dev>
References: <487173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487173/commits/97a8ceb48bc6521983b405e89661c1fcba83d369
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jenkins-job-builder/default.nix          | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jenkins-job-builder/default.nix b/pkgs/development/python-modules/jenkins-job-builder/default.nix
index 3f4c2cb1fc92..fcb9bab4db5b 100644
--- a/pkgs/development/python-modules/jenkins-job-builder/default.nix
+++ b/pkgs/development/python-modules/jenkins-job-builder/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "jenkins-job-builder";
-  version = "6.4.2";
-  format = "setuptools";
+  version = "6.4.4";
+  pyproject = true;
 
   build-system = [ setuptools ];
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-G+DVRd6o3GwTdFNnJkotIidrxexJZSdgCGXTA4KnJJA=";
+    hash = "sha256-7PpCDpe3KLRpt+R/Nu+qxdDxLKWVqTiCPK3j+nNaum8=";
   };
 
   postPatch = ''
