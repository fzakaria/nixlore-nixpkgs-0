From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python310Packages.ruff-api: remove disabled
Date: Wed, 05 Nov 2025 04:54:19 +0000
Message-ID: <458721.patch.c1901d1e18ed@nixpkgs.nixlore.dev>
In-Reply-To: <458721@nixpkgs.nixlore.dev>
References: <458721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458721/commits/c1901d1e18ed0b1137c7acab435c6d99e8f398d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ruff-api/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/ruff-api/default.nix b/pkgs/development/python-modules/ruff-api/default.nix
index a5e194e2ca11..5b067b9b0c1f 100644
--- a/pkgs/development/python-modules/ruff-api/default.nix
+++ b/pkgs/development/python-modules/ruff-api/default.nix
@@ -5,7 +5,6 @@
   cargo,
   fetchFromGitHub,
   libiconv,
-  pythonOlder,
   rustc,
   rustPlatform,
 }:
@@ -15,8 +14,6 @@ buildPythonPackage rec {
   version = "0.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "amyreese";
     repo = "ruff-api";
