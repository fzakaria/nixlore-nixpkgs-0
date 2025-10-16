From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.jsonargparse: remove disabled
Date: Thu, 16 Oct 2025 09:36:48 +0000
Message-ID: <452531.patch.076256c6f8bb@nixpkgs.nixlore.dev>
In-Reply-To: <452531@nixpkgs.nixlore.dev>
References: <452531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452531/commits/076256c6f8bb7016dce0d564c5e13c45bf70c8df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed dependency on pythonOlder for version 3.11.
---
 pkgs/development/python-modules/jsonargparse/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index 39bae50617f0..d0edd890c88f 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -10,7 +10,6 @@
   omegaconf,
   pytest-subtests,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   reconplogger,
   requests,
@@ -27,8 +26,6 @@ buildPythonPackage rec {
   version = "4.42.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "omni-us";
     repo = "jsonargparse";
