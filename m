From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.url-normalize: 3.0.0 -> 3.0.1
Date: Thu, 24 Sep 2026 08:29:34 +0000
Message-ID: <566418.patch.7ec29dbde789@nixpkgs.nixlore.dev>
In-Reply-To: <566418@nixpkgs.nixlore.dev>
References: <566418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566418/commits/7ec29dbde7894b1ad94bc3a0144f5aee6d42cca1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/url-normalize/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/url-normalize/default.nix b/pkgs/development/python-modules/url-normalize/default.nix
index 149a7f542020..abac24544e3d 100644
--- a/pkgs/development/python-modules/url-normalize/default.nix
+++ b/pkgs/development/python-modules/url-normalize/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "url-normalize";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "niksite";
     repo = "url-normalize";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RZORbZfeRfzGJFsLXJUuqXVFsD8TfcHzjBGb80cTetQ=";
+    hash = "sha256-N1AWJVG12wTLmrSEXFiYfS0+SBvan1I5p3lYaD1D228=";
   };
 
   build-system = [ setuptools ];
