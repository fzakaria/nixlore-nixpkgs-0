From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.lxmf: remove disabled
Date: Thu, 20 Nov 2025 09:09:02 +0000
Message-ID: <463419.patch.b9244ee44af9@nixpkgs.nixlore.dev>
In-Reply-To: <463419@nixpkgs.nixlore.dev>
References: <463419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463419/commits/b9244ee44af9d20bbf674d731b8e9c51197bbe94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lxmf/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/lxmf/default.nix b/pkgs/development/python-modules/lxmf/default.nix
index 0d5395388d7e..b49e18f29e1b 100644
--- a/pkgs/development/python-modules/lxmf/default.nix
+++ b/pkgs/development/python-modules/lxmf/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   rns,
   setuptools,
 }:
@@ -12,8 +11,6 @@ buildPythonPackage rec {
   version = "0.9.3";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "markqvist";
     repo = "lxmf";
