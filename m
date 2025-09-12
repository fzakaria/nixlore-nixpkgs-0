From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-sat: 0.1.8.dev20 -> 0.1.7.dev15
Date: Fri, 12 Sep 2025 08:23:54 +0000
Message-ID: <442303.patch.a44873b8c4e6@nixpkgs.nixlore.dev>
In-Reply-To: <442303@nixpkgs.nixlore.dev>
References: <442303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442303/commits/a44873b8c4e69c9df9a9d7dac9fbd73fc715ea95
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-sat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/python-sat/default.nix b/pkgs/development/python-modules/python-sat/default.nix
index a64ab34d2cd1..eab5a2c57ee6 100644
--- a/pkgs/development/python-modules/python-sat/default.nix
+++ b/pkgs/development/python-modules/python-sat/default.nix
@@ -8,7 +8,7 @@
 }:
 buildPythonPackage rec {
   pname = "python-sat";
-  version = "0.1.8.dev20";
+  version = "0.1.7.dev15";
   format = "setuptools";
 
   src = fetchFromGitHub {
