From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python313Packages.dissect-btrfs: 1.7 -> 1.9
Date: Thu, 27 Nov 2025 19:02:34 +0000
Message-ID: <465706.patch.7123f9682e7a@nixpkgs.nixlore.dev>
In-Reply-To: <465706@nixpkgs.nixlore.dev>
References: <465706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465706/commits/7123f9682e7aa21f1387f5c8facf7d8cac15340e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fox-it/dissect.btrfs/compare/1.7...1.9

Changelog: https://github.com/fox-it/dissect.btrfs/releases/tag/1.9
---
 pkgs/development/python-modules/dissect-btrfs/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-btrfs/default.nix b/pkgs/development/python-modules/dissect-btrfs/default.nix
index f1a5504d2418..f223bc6a46c6 100644
--- a/pkgs/development/python-modules/dissect-btrfs/default.nix
+++ b/pkgs/development/python-modules/dissect-btrfs/default.nix
@@ -6,7 +6,6 @@
   fetchFromGitHub,
   google-crc32c,
   python-lzo,
-  pythonOlder,
   setuptools,
   setuptools-scm,
   zstandard,
@@ -14,16 +13,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-btrfs";
-  version = "1.7";
+  version = "1.9";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.btrfs";
     tag = version;
-    hash = "sha256-BREkGrQ1khz+uPahHeMwD0V8JytQY1K/oYa7nxP+bR0=";
+    hash = "sha256-qOyPMDZtudrvZNlyiL16gv513zuTCd2O14Q4QwHMmoc=";
   };
 
   nativeBuildInputs = [
