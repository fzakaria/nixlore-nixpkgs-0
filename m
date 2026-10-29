From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.xstatic-jquery-ui: fix build
Date: Thu, 29 Oct 2026 01:35:30 +0000
Message-ID: <580340.patch.e8ddc0534e05@nixpkgs.nixlore.dev>
In-Reply-To: <580340@nixpkgs.nixlore.dev>
References: <580340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580340/commits/e8ddc0534e05181db9c90e2c26bbd122a7797242
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous pname results in 404s for 1.13.0.2 on download attempts (but
not earlier versions)
---
 pkgs/development/python-modules/xstatic-jquery-ui/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/xstatic-jquery-ui/default.nix b/pkgs/development/python-modules/xstatic-jquery-ui/default.nix
index a5788bf13228..f37f73c7036f 100644
--- a/pkgs/development/python-modules/xstatic-jquery-ui/default.nix
+++ b/pkgs/development/python-modules/xstatic-jquery-ui/default.nix
@@ -14,7 +14,7 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   src = fetchPypi {
-    pname = "XStatic-jquery-ui";
+    pname = "xstatic_jquery_ui";
     inherit (finalAttrs) version;
     hash = "sha256-EbKqfqoa1pxuWUyuEagXqPoXHOyc64KuLKS6fpPVrkM=";
   };
