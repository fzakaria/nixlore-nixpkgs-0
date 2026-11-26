From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlsx2csv: 0.8.6 -> 0.8.7
Date: Thu, 26 Nov 2026 12:32:52 +0000
Message-ID: <593596.patch.10e5e82144f1@nixpkgs.nixlore.dev>
In-Reply-To: <593596@nixpkgs.nixlore.dev>
References: <593596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593596/commits/10e5e82144f1bf08cc3f90279c9af5cda6e8cd08
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xlsx2csv/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xlsx2csv/default.nix b/pkgs/development/python-modules/xlsx2csv/default.nix
index d75078365299..433d85134c31 100644
--- a/pkgs/development/python-modules/xlsx2csv/default.nix
+++ b/pkgs/development/python-modules/xlsx2csv/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "xlsx2csv";
-  version = "0.8.6";
+  version = "0.8.7";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-YY/FAmEoYN6KuOPWGV6Z7zMv/8aDN/a4nllpCq0NILU=";
+    hash = "sha256-8QndlVZeAVz49DD0o3/TcfT/s4qVaj+Wm8PVMlWTr94=";
   };
 
   nativeBuildInputs = [
