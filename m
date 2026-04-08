From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.param: 2.4.1 -> 2.5.0b5
Date: Wed, 08 Apr 2026 10:54:04 +0000
Message-ID: <507857.patch.5ff419a98e7e@nixpkgs.nixlore.dev>
In-Reply-To: <507857@nixpkgs.nixlore.dev>
References: <507857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507857/commits/5ff419a98e7ea14a34c48d7916561a237f0c9bfa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/param/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/param/default.nix b/pkgs/development/python-modules/param/default.nix
index 2c7ed86bf3f9..a0d2f8b1531c 100644
--- a/pkgs/development/python-modules/param/default.nix
+++ b/pkgs/development/python-modules/param/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "param";
-  version = "2.4.1";
+  version = "2.5.0b5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "holoviz";
     repo = "param";
     tag = "v${version}";
-    hash = "sha256-7TbxpGDkDJqG7Ssoo96hemBWAq/iymzjrm7KO7+OXPU=";
+    hash = "sha256-ODIh2suTCJpVrBaVxAS0098kON4AGSYB7kcD0qIUaBk=";
   };
 
   build-system = [
