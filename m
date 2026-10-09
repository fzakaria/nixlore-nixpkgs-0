From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.awslambdaric: 4.1.0 -> 4.2.3
Date: Fri, 09 Oct 2026 21:21:09 +0000
Message-ID: <572248.patch.ff3df1682391@nixpkgs.nixlore.dev>
In-Reply-To: <572248@nixpkgs.nixlore.dev>
References: <572248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572248/commits/ff3df16823914df6ccd362195c74923b6f2824c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awslambdaric/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index c61fc8e80fed..839b7a27f987 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -16,14 +16,14 @@
 }:
 buildPythonPackage rec {
   pname = "awslambdaric";
-  version = "4.1.0";
+  version = "4.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-lambda-python-runtime-interface-client";
     tag = version;
-    hash = "sha256-TePJeZ9SzJPjZ+oNOQXfQ2Eh133ihdHS6Rc/kJr5lgE=";
+    hash = "sha256-Ft+95JMqm9yPQp4NDX8tC9PXSHMWlH1Qk9J+7T4V7fg=";
   };
 
   propagatedBuildInputs = [
