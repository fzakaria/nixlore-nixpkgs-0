From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.netutils: remove disabled
Date: Thu, 23 Oct 2025 17:28:02 +0000
Message-ID: <454974.patch.2ab76f6080a1@nixpkgs.nixlore.dev>
In-Reply-To: <454974@nixpkgs.nixlore.dev>
References: <454974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454974/commits/2ab76f6080a10a6d9477de6317825031060d6fe6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed pythonOlder restriction for version 3.8.
---
 pkgs/development/python-modules/netutils/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/netutils/default.nix b/pkgs/development/python-modules/netutils/default.nix
index db49824623ab..26784e013ca5 100644
--- a/pkgs/development/python-modules/netutils/default.nix
+++ b/pkgs/development/python-modules/netutils/default.nix
@@ -7,7 +7,6 @@
   napalm,
   poetry-core,
   pytestCheckHook,
-  pythonOlder,
   pyyaml,
   toml,
 }:
@@ -17,8 +16,6 @@ buildPythonPackage rec {
   version = "1.15.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "networktocode";
     repo = "netutils";
