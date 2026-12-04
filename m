From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.midea-local: 15.2.1 -> 15.4.0
Date: Fri, 04 Dec 2026 22:19:24 +0000
Message-ID: <597696.patch.bcbdffd95489@nixpkgs.nixlore.dev>
In-Reply-To: <597696@nixpkgs.nixlore.dev>
References: <597696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597696/commits/bcbdffd95489d85370fcc91d6d13cdb21ce66e65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/midea-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index 2c68a1278967..b0c57f4b1b03 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "15.2.1";
+  version = "15.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rgryUG5uvmGw5j0fZY0dr+4jHLj2qDAbj8CkI+FA7OM=";
+    hash = "sha256-7ztyoImYJBpmt17IuljjsNa+hunM0rDcJC8ESZrSinE=";
   };
 
   postPatch = ''
