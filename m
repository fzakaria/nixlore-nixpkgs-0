From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scalecodec: 1.2.12 -> 2.0.0a2
Date: Thu, 21 May 2026 13:12:25 +0000
Message-ID: <522649.patch.cee56227af12@nixpkgs.nixlore.dev>
In-Reply-To: <522649@nixpkgs.nixlore.dev>
References: <522649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522649/commits/cee56227af126ca76907f16b16a9056821fb9590
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scalecodec/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scalecodec/default.nix b/pkgs/development/python-modules/scalecodec/default.nix
index 3b7f4cfd15ac..8dcac2fdf758 100644
--- a/pkgs/development/python-modules/scalecodec/default.nix
+++ b/pkgs/development/python-modules/scalecodec/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scalecodec";
-  version = "1.2.12";
+  version = "2.0.0a2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "JAMdotTech";
     repo = "py-scale-codec";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-e6SDVivkVZjL84kcvkPs+5S2iD79+p+dGjhUWuS50Fc=";
+    hash = "sha256-rCt8QiBVXoQYAXw3ZxJhzaYQCTzrAR3lOtpmONaOfNA=";
   };
 
   build-system = [ setuptools ];
