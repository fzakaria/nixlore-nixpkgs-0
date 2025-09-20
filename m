From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.msrplib: Fix version
Date: Sat, 20 Sep 2025 19:27:09 +0000
Message-ID: <444745.patch.605ed4bdf5a0@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745/commits/605ed4bdf5a0470b7b5001ea714aaef115cc6dc4
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So passthru.updateScript is happy.
---
 pkgs/development/python-modules/msrplib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/msrplib/default.nix b/pkgs/development/python-modules/msrplib/default.nix
index 0ccdbdd1b87c..5eaebc206c2e 100644
--- a/pkgs/development/python-modules/msrplib/default.nix
+++ b/pkgs/development/python-modules/msrplib/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "msrplib";
-  version = "0.20.1-unstable-2021-06-01";
+  version = "0.21.0-unstable-2021-06-01";
   pyproject = true;
 
   src = fetchFromGitHub {
