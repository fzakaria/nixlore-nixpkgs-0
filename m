From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.temporalio: 1.34.0 -> 1.36.0
Date: Fri, 13 Nov 2026 17:58:32 +0000
Message-ID: <587784.patch.6c99cd3f029c@nixpkgs.nixlore.dev>
In-Reply-To: <587784@nixpkgs.nixlore.dev>
References: <587784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587784/commits/6c99cd3f029c863ab9b4b32402523d90dde753f6
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/temporalio/sdk-python/releases/tag/1.36.0

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/development/python-modules/temporalio/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 8fa06750a0d0..4809f540ee0c 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "temporalio";
-  version = "1.34.0";
+  version = "1.36.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     repo = "sdk-python";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-gt5X/9R1213hkdc/+J+zwYo3ItCpzNmQQj8t1Uca3WQ=";
+    hash = "sha256-V66eqH5rERC9EdzAMrJEDlzecky/0BMN52O1VBpAiOo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -43,7 +43,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-y8R5KFAbSAQcMqVfuq9MUkb/FtsJE/2xt1L0VD6Vf9w=";
+    hash = "sha256-LxKaviW+MKikllJSyz9YZy63ODSvdXI3gBEPgK42bDc=";
   };
 
   cargoRoot = "temporalio/bridge";
