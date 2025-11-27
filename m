From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-fontconfig: 0.6.1 -> 0.6.2.post1
Date: Thu, 27 Nov 2025 21:23:50 +0000
Message-ID: <465744.patch.bc5d4f90ea62@nixpkgs.nixlore.dev>
In-Reply-To: <465744@nixpkgs.nixlore.dev>
References: <465744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465744/commits/bc5d4f90ea62c2858986bd568cca2c87687055ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-fontconfig/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-fontconfig/default.nix b/pkgs/development/python-modules/python-fontconfig/default.nix
index 18f40cbb647c..525dd43a5f87 100644
--- a/pkgs/development/python-modules/python-fontconfig/default.nix
+++ b/pkgs/development/python-modules/python-fontconfig/default.nix
@@ -22,13 +22,13 @@ let
 in
 buildPythonPackage rec {
   pname = "python-fontconfig";
-  version = "0.6.1";
+  version = "0.6.2.post1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_fontconfig";
     inherit version;
-    sha256 = "sha256-qka4KksXW9LPn+Grmyng3kyrhwIEG7UEpVDeKfX89zM=";
+    sha256 = "sha256-SDcpAwVhNxDPbFFduJIyhNoG5PSKVJ0v6OLUJ2rtPnM=";
   };
 
   build-system = [
