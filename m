From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.boto3-stubs: 1.43.121 -> 1.43.122
Date: Fri, 30 Oct 2026 09:08:54 +0000
Message-ID: <580889.patch.3a27a56ef1d8@nixpkgs.nixlore.dev>
In-Reply-To: <580889@nixpkgs.nixlore.dev>
References: <580889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580889/commits/3a27a56ef1d831024df1310f4200ec85b176dc96
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3-stubs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3-stubs/default.nix b/pkgs/development/python-modules/boto3-stubs/default.nix
index a3064482d23f..e77b9d46b6f4 100644
--- a/pkgs/development/python-modules/boto3-stubs/default.nix
+++ b/pkgs/development/python-modules/boto3-stubs/default.nix
@@ -358,13 +358,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "boto3-stubs";
-  version = "1.43.121";
+  version = "1.43.122";
   pyproject = true;
 
   src = fetchPypi {
     pname = "boto3_stubs";
     inherit (finalAttrs) version;
-    hash = "sha256-gU6l4AWEZwTWOIkf1kGLMif1YwHYLHbktp/o+3TaEhI=";
+    hash = "sha256-mEzHkUle9JMErRLwRhJV+bIaQnWdVmI7IIajl5InM30=";
   };
 
   build-system = [ setuptools ];
