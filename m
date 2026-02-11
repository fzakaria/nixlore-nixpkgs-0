From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.asdf-standard: 1.4.0 -> 1.5.0
Date: Wed, 11 Feb 2026 20:41:35 +0000
Message-ID: <489529.patch.a57e8c45f10d@nixpkgs.nixlore.dev>
In-Reply-To: <489529@nixpkgs.nixlore.dev>
References: <489529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489529/commits/a57e8c45f10d65add9911b4a0d70222252cef8ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/asdf-standard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asdf-standard/default.nix b/pkgs/development/python-modules/asdf-standard/default.nix
index 891f0c64ee71..84f4fa84830e 100644
--- a/pkgs/development/python-modules/asdf-standard/default.nix
+++ b/pkgs/development/python-modules/asdf-standard/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "asdf-standard";
-  version = "1.4.0";
+  version = "1.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "asdf_standard";
     inherit version;
-    hash = "sha256-DF8SHQ24fLd4DWGgh/OSxRBM4ggBbPsqEwyc6pEs/dw=";
+    hash = "sha256-WULK99FD859y9jRIQ3PH9AzkhXHR2zwnHhOFjjP+WWY=";
   };
 
   build-system = [ setuptools-scm ];
