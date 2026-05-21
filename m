From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.msal: 1.34.0 -> 1.36.0
Date: Thu, 21 May 2026 09:09:55 +0000
Message-ID: <522580.patch.c75df6cb4cbf@nixpkgs.nixlore.dev>
In-Reply-To: <522580@nixpkgs.nixlore.dev>
References: <522580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522580/commits/c75df6cb4cbf50b54588e3b84ad07493affef7dd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/AzureAD/microsoft-authentication-library-for-python/releases/tag/1.36.0
---
 pkgs/development/python-modules/msal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msal/default.nix b/pkgs/development/python-modules/msal/default.nix
index f053b318e350..f5c88b0ca76e 100644
--- a/pkgs/development/python-modules/msal/default.nix
+++ b/pkgs/development/python-modules/msal/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msal";
-  version = "1.34.0";
+  version = "1.36.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-drqDtxbqWm11sCecCsNToOBbggyh9mgsDrf0UZDEPC8=";
+    hash = "sha256-P2pK8rA2tHakIVERxCl7Tm4jbtGGzYBPrvuiPkmQl4s=";
   };
 
   build-system = [ setuptools ];
