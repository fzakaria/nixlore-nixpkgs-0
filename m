From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-openapi: 0.9.0 -> 0.10.0
Date: Mon, 19 Oct 2026 23:43:32 +0000
Message-ID: <576165.patch.8ed0db962a0b@nixpkgs.nixlore.dev>
In-Reply-To: <576165@nixpkgs.nixlore.dev>
References: <576165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576165/commits/8ed0db962a0b529c031b73e07e3d7ee5d647c3cf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sphinxcontrib-openapi/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index 82d207bea4f7..58d0429ae5fb 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sphinxcontrib-openapi";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sphinx-contrib";
     repo = "openapi";
     tag = finalAttrs.version;
-    hash = "sha256-PmT2GcOvO7KmWwjdqkuZ9cgoIZwbg82V21Opsfhz+mY=";
+    hash = "sha256-gGxAXkT3ClFRdwk0enfLERqlAs3PupqhiNknU1WSaSg=";
   };
 
   build-system = [
