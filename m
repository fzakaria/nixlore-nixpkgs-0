From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.linode-api: remove disabled
Date: Thu, 09 Oct 2025 07:52:47 +0000
Message-ID: <450206.patch.23f20244ece5@nixpkgs.nixlore.dev>
In-Reply-To: <450206@nixpkgs.nixlore.dev>
References: <450206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450206/commits/23f20244ece5131b363780fdb587073a17008e0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/linode-api/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/linode-api/default.nix b/pkgs/development/python-modules/linode-api/default.nix
index 7ab7fc32c1a9..81d65e2e7972 100644
--- a/pkgs/development/python-modules/linode-api/default.nix
+++ b/pkgs/development/python-modules/linode-api/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   requests,
   polling,
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "5.37.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   # Sources from Pypi exclude test fixtures
   src = fetchFromGitHub {
     owner = "linode";
