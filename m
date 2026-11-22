From: "Nicolas Benes" <nbenes.gh@xandea.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nitrokey: 0.5.1 -> 0.5.2
Date: Sun, 22 Nov 2026 14:35:33 +0000
Message-ID: <591751.patch.8484e22b0f3b@nixpkgs.nixlore.dev>
In-Reply-To: <591751@nixpkgs.nixlore.dev>
References: <591751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591751/commits/8484e22b0f3b0816ff8cc5dff975b70ea68b8a3a
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Nitrokey/nitrokey-sdk-py/releases/tag/v0.5.2
---
 pkgs/development/python-modules/nitrokey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nitrokey/default.nix b/pkgs/development/python-modules/nitrokey/default.nix
index fb788174a1b4..bd118379114d 100644
--- a/pkgs/development/python-modules/nitrokey/default.nix
+++ b/pkgs/development/python-modules/nitrokey/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nitrokey";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Nitrokey";
     repo = "nitrokey-sdk-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zzdm1A1zlxuMVqAd/KwKFvrDGGyCyHN52OY5iezAr9k=";
+    hash = "sha256-HvTirrcOHyG9e++5xvAprGEbLNENuL/hZHduswB7Vv8=";
   };
 
   pythonRelaxDeps = [
