From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.walrus: remove disabled
Date: Wed, 07 Jan 2026 09:43:07 +0000
Message-ID: <477682.patch.95a4247e013d@nixpkgs.nixlore.dev>
In-Reply-To: <477682@nixpkgs.nixlore.dev>
References: <477682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477682/commits/95a4247e013d2fee66f490a1b54f61615877f9d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the pythonOlder dependency check for version 3.7.
---
 pkgs/development/python-modules/walrus/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/walrus/default.nix b/pkgs/development/python-modules/walrus/default.nix
index 26fc48f38580..ca571459b55d 100644
--- a/pkgs/development/python-modules/walrus/default.nix
+++ b/pkgs/development/python-modules/walrus/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   redis,
   redisTestHook,
   setuptools,
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.9.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "coleifer";
     repo = "walrus";
