From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mkdocs-simple-blog: 0.4.1 -> 0.4.3
Date: Mon, 17 Aug 2026 23:18:51 +0000
Message-ID: <553750.patch.9dbd395eeaf3@nixpkgs.nixlore.dev>
In-Reply-To: <553750@nixpkgs.nixlore.dev>
References: <553750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553750/commits/9dbd395eeaf311ad79bf9911533427ae1f030492
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mkdocs-simple-blog/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
index 71a6a0084aa4..4ab213a5dc98 100644
--- a/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
+++ b/pkgs/development/python-modules/mkdocs-simple-blog/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mkdocs-simple-blog";
-  version = "0.4.1";
+  version = "0.4.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "FernandoCelmer";
     repo = "mkdocs-simple-blog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lp0+mJYyP7Qz/gJCI7+tKh9fZArWs2u1ZusnVUax7A4=";
+    hash = "sha256-Z2+ou+bjE/glInl4of0gkoNEc9eGD8k/LDcQpKGWsB8=";
   };
 
   build-system = [ poetry-core ];
