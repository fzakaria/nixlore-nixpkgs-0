From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pygmt: remove disabled
Date: Thu, 15 Jan 2026 04:25:35 +0000
Message-ID: <480248.patch.9d70c5e5d1af@nixpkgs.nixlore.dev>
In-Reply-To: <480248@nixpkgs.nixlore.dev>
References: <480248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480248/commits/9d70c5e5d1afcb3d5bc54902e8eac84f537cefaa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed dependency on pythonOlder and its usage.
---
 pkgs/development/python-modules/pygmt/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pygmt/default.nix b/pkgs/development/python-modules/pygmt/default.nix
index bb169b6d572f..94b45de4ac5d 100644
--- a/pkgs/development/python-modules/pygmt/default.nix
+++ b/pkgs/development/python-modules/pygmt/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  pythonOlder,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools-scm,
@@ -20,8 +19,6 @@ buildPythonPackage rec {
   version = "0.18.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "GenericMappingTools";
     repo = "pygmt";
