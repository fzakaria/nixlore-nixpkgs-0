From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3.pkgs.units-llnl: set FOO = BAR
Date: Thu, 07 Aug 2025 13:39:33 +0000
Message-ID: <431753.patch.44ee47707f95@nixpkgs.nixlore.dev>
In-Reply-To: <431753@nixpkgs.nixlore.dev>
References: <431753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431753/commits/44ee47707f95ea165d118395571c5e0e359680cd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/units-llnl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/units-llnl/default.nix b/pkgs/development/python-modules/units-llnl/default.nix
index 03d0cfda1515..645a1d160156 100644
--- a/pkgs/development/python-modules/units-llnl/default.nix
+++ b/pkgs/development/python-modules/units-llnl/default.nix
@@ -37,6 +37,7 @@ buildPythonPackage {
   ];
   dontUseCmakeConfigure = true;
   env = {
+    FOO = "BAR";
     SKBUILD_CMAKE_ARGS = lib.strings.concatStringsSep ";" (
       cmakeFlags
       ++ [
