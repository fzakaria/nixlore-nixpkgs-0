From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysim: unstable-2023-08-13 -> 1.0
Date: Fri, 12 Sep 2025 10:13:07 +0000
Message-ID: <442327.patch.74f4e2aec0da@nixpkgs.nixlore.dev>
In-Reply-To: <442327@nixpkgs.nixlore.dev>
References: <442327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442327/commits/74f4e2aec0dabdfc3316c89bc98f149a40143968
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysim/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pysim/default.nix b/pkgs/development/python-modules/pysim/default.nix
index 99563f726096..a6642bf197f6 100644
--- a/pkgs/development/python-modules/pysim/default.nix
+++ b/pkgs/development/python-modules/pysim/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage {
   pname = "pysim";
-  version = "unstable-2023-08-13";
+  version = "1.0";
   format = "pyproject";
 
   src = fetchFromGitHub {
