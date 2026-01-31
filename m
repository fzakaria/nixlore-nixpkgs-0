From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.x3dh: 1.2.0 -> 1.3.0
Date: Sat, 31 Jan 2026 05:00:11 +0000
Message-ID: <485558.patch.29156dfe6f0b@nixpkgs.nixlore.dev>
In-Reply-To: <485558@nixpkgs.nixlore.dev>
References: <485558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485558/commits/29156dfe6f0bc3152d9f76716e8638d6866743a0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/x3dh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/x3dh/default.nix b/pkgs/development/python-modules/x3dh/default.nix
index 009cb14564dd..feb3ceaff8a9 100644
--- a/pkgs/development/python-modules/x3dh/default.nix
+++ b/pkgs/development/python-modules/x3dh/default.nix
@@ -13,14 +13,14 @@
 }:
 buildPythonPackage rec {
   pname = "x3dh";
-  version = "1.2.0";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Syndace";
     repo = "python-x3dh";
     tag = "v${version}";
-    hash = "sha256-NLuFfkutFtNrpBcLA/83QArCDrlrT+i85s2d6FHtuT0=";
+    hash = "sha256-F2uUooi9N4Ib9cyDul4LXVtG99UYxhEGpZU427P1DFQ=";
   };
 
   strictDeps = true;
