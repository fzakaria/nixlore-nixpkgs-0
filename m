From: =?utf-8?q?Tom=C3=A1s_Rivera?= <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gp-saml-gui: follow version conventions
Date: Thu, 11 Jun 2026 09:12:19 +0000
Message-ID: <530652.patch.cd9c622f33b4@nixpkgs.nixlore.dev>
In-Reply-To: <530652@nixpkgs.nixlore.dev>
References: <530652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530652/commits/cd9c622f33b47246e375eb61a225ee0a01a528db
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gp/gp-saml-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gp/gp-saml-gui/package.nix b/pkgs/by-name/gp/gp-saml-gui/package.nix
index d110c103cdcd..eea5dec1c21e 100644
--- a/pkgs/by-name/gp/gp-saml-gui/package.nix
+++ b/pkgs/by-name/gp/gp-saml-gui/package.nix
@@ -11,7 +11,7 @@
 }:
 python3Packages.buildPythonPackage (finalAttrs: {
   pname = "gp-saml-gui";
-  version = "0.1+20240731-${lib.strings.substring 0 7 finalAttrs.src.rev}";
+  version = "0.1-unstable-2024-07-31";
   pyproject = true;
 
   build-system = with python3Packages; [ setuptools ];
