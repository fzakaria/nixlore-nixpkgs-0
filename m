From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dissect-qnxfs: 1.0 -> 1.1
Date: Thu, 11 Sep 2025 05:20:11 +0000
Message-ID: <441963.patch.becc4d99528e@nixpkgs.nixlore.dev>
In-Reply-To: <441963@nixpkgs.nixlore.dev>
References: <441963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441963/commits/becc4d99528ee1fdbc180b0c2ccfcc8de06a6902
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dissect-qnxfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dissect-qnxfs/default.nix b/pkgs/development/python-modules/dissect-qnxfs/default.nix
index fede97c6eef9..0bf58f3af9b1 100644
--- a/pkgs/development/python-modules/dissect-qnxfs/default.nix
+++ b/pkgs/development/python-modules/dissect-qnxfs/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "dissect-qnxfs";
-  version = "1.0";
+  version = "1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fox-it";
     repo = "dissect.qnxfs";
     tag = version;
-    hash = "sha256-UnEwBcaBP64qIWVYWcsxxjWuiAM9yOCGWevnNonQn+8=";
+    hash = "sha256-XKiVfJWxrh4rAVXrQMd761cU8t9PhtCXkZOORd2euA8=";
   };
 
   build-system = [
