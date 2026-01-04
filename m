From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosmb: 0.4.13 -> 0.4.14
Date: Sun, 04 Jan 2026 23:41:34 +0000
Message-ID: <476987.patch.5687d5b0cc77@nixpkgs.nixlore.dev>
In-Reply-To: <476987@nixpkgs.nixlore.dev>
References: <476987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476987/commits/5687d5b0cc77262cdcae55d77dc6b11cf69478c1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiosmb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosmb/default.nix b/pkgs/development/python-modules/aiosmb/default.nix
index ba4fb2bd08f8..810a67357ed1 100644
--- a/pkgs/development/python-modules/aiosmb/default.nix
+++ b/pkgs/development/python-modules/aiosmb/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "aiosmb";
-  version = "0.4.13";
+  version = "0.4.14";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-ytnzpUnshwKczXgqNPL0vouBMSgY52zONOrwraUVnk8=";
+    hash = "sha256-So6u+sX7EOEIjrYejfWK/z/mH9bxHOcu/YpjF1VfAsM=";
   };
 
   build-system = [ setuptools ];
