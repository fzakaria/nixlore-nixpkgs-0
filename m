From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colorful: 0.5.8 -> 0.6.0a1
Date: Thu, 04 Jun 2026 09:57:02 +0000
Message-ID: <527906.patch.9d4abd3c4a76@nixpkgs.nixlore.dev>
In-Reply-To: <527906@nixpkgs.nixlore.dev>
References: <527906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527906/commits/9d4abd3c4a76bb68fec427a1c2c2a128356431a7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colorful/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colorful/default.nix b/pkgs/development/python-modules/colorful/default.nix
index cf890a3b95b4..ec27ac8c6f5d 100644
--- a/pkgs/development/python-modules/colorful/default.nix
+++ b/pkgs/development/python-modules/colorful/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "colorful";
-  version = "0.5.8";
+  version = "0.6.0a1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "timofurrer";
     repo = "colorful";
     tag = "v${version}";
-    hash = "sha256-nztVTfBimRDXwPYk3LNMZKa1ItbgqM2ukgZs8hI8TwE=";
+    hash = "sha256-6ed7RgaYAr4eUtaiD4o+gJhgIWYA3wFR32nHoazV10s=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
