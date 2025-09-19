From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bcf: 1.9.0 -> 1.9.1
Date: Fri, 19 Sep 2025 12:22:48 +0000
Message-ID: <444326.patch.f2832f05e6e1@nixpkgs.nixlore.dev>
In-Reply-To: <444326@nixpkgs.nixlore.dev>
References: <444326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444326/commits/f2832f05e6e19f1d80eed30368f074eed54c19b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bcf/default.nix b/pkgs/development/python-modules/bcf/default.nix
index f8a1f6825d8e..8d9b29bb8daa 100644
--- a/pkgs/development/python-modules/bcf/default.nix
+++ b/pkgs/development/python-modules/bcf/default.nix
@@ -15,14 +15,14 @@
 }:
 buildPythonPackage rec {
   pname = "bcf";
-  version = "1.9.0";
+  version = "1.9.1";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "hardwario";
     repo = "bch-firmware-tool";
     rev = "v${version}";
-    sha256 = "i28VewTB2XEZSfk0UeCuwB7Z2wz4qPBhzvxJIYkKwJ4=";
+    sha256 = "sha256-xKggVEN3O0umDEt358xc+79/SEVm2peMjfFHGTppTEo=";
   };
 
   postPatch = ''
