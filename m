From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.knowit: 0.7.1 -> 0.8.0
Date: Tue, 01 Dec 2026 16:24:48 +0000
Message-ID: <596165.patch.e9df688e740b@nixpkgs.nixlore.dev>
In-Reply-To: <596165@nixpkgs.nixlore.dev>
References: <596165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596165/commits/e9df688e740bf20e0a6671c3a9962b3854ed4ebb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/knowit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knowit/default.nix b/pkgs/development/python-modules/knowit/default.nix
index 7962a7679521..aed79e0ef53a 100644
--- a/pkgs/development/python-modules/knowit/default.nix
+++ b/pkgs/development/python-modules/knowit/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knowit";
-  version = "0.7.1";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "knowit";
     tag = finalAttrs.version;
-    hash = "sha256-XH3+oxFqx3FcKtXwCPXJJZqWNYeMmO14IuDRF2fx3Wc=";
+    hash = "sha256-xqm/N6XW6ujSuOADHb9rsU5ZyAfPmC2ztwDvm5/apEo=";
   };
 
   matroska_test_zip = fetchzip {
