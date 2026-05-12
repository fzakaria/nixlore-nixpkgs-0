From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tivars: 0.9.2 -> 1.1.1
Date: Tue, 12 May 2026 09:21:06 +0000
Message-ID: <519311.patch.865b11d97e56@nixpkgs.nixlore.dev>
In-Reply-To: <519311@nixpkgs.nixlore.dev>
References: <519311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519311/commits/865b11d97e563621d99f33c646ded7c926f5e1bb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tivars/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tivars/default.nix b/pkgs/development/python-modules/tivars/default.nix
index 50d5bcc88ce8..981472e4b7f2 100644
--- a/pkgs/development/python-modules/tivars/default.nix
+++ b/pkgs/development/python-modules/tivars/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "tivars";
-  version = "0.9.2";
+  version = "1.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TI-Toolkit";
     repo = "tivars_lib_py";
     tag = "v${version}";
-    hash = "sha256-4c5wRv78Rql9k98WNT58As/Ir1YJpTeoBdkft9TIn7o=";
+    hash = "sha256-mVMrOZIkqHlEUDSxBEMyhFTTiFyrTxz9K2SlH3WtVS0=";
     fetchSubmodules = true;
   };
 
