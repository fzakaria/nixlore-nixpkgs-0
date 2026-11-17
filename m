From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.paperless-ngx-erechnung: 0.1.3 -> 0.1.4
Date: Tue, 17 Nov 2026 14:14:11 +0000
Message-ID: <589529.patch.5b8ac75b6474@nixpkgs.nixlore.dev>
In-Reply-To: <589529@nixpkgs.nixlore.dev>
References: <589529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589529/commits/5b8ac75b647446f4529e1876227dc441b5eeb3d9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitbetterde/paperless-ngx-erechnung/compare/v0.1.3...v0.1.4

Changelog: https://github.com/bitbetterde/paperless-ngx-erechnung/releases/tag/v0.1.4
---
 .../python-modules/paperless-ngx-erechnung/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix b/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
index b65bdef456bd..cd473e47a49e 100644
--- a/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
+++ b/pkgs/development/python-modules/paperless-ngx-erechnung/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "paperless-ngx-erechnung";
-  version = "0.1.3";
+  version = "0.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bitbetterde";
     repo = "paperless-ngx-erechnung";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cdi3dFloqN1XvMaojdrU39Z9kskEabxMgK5KklBazsU=";
+    hash = "sha256-ArQwZlAYOtlSdGzSanRo4tCT1DKrGaL/PLEJsWYRMq4=";
   };
 
   postPatch = ''
