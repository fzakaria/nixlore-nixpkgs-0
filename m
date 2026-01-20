From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packaegs.sdflit: 0.2.6 -> 0.2.8
Date: Tue, 20 Jan 2026 13:41:28 +0000
Message-ID: <481948.patch.79333a2d016a@nixpkgs.nixlore.dev>
In-Reply-To: <481948@nixpkgs.nixlore.dev>
References: <481948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481948/commits/79333a2d016a204e0e07023d1b83bc1824b735c4
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sdflit/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/sdflit/default.nix b/pkgs/development/python-modules/sdflit/default.nix
index fbb48e9bb131..2982edc7f534 100644
--- a/pkgs/development/python-modules/sdflit/default.nix
+++ b/pkgs/development/python-modules/sdflit/default.nix
@@ -8,13 +8,13 @@
 }:
 
 let
-  version = "0.2.6";
+  version = "0.2.8";
 
   src = fetchFromGitHub {
     owner = "yzx9";
     repo = "sdflit";
     tag = "v${version}";
-    hash = "sha256-Ze3J5Dp+TskhIiGP6kMK3AIHLnhVBuEaKJokccIr+SM=";
+    hash = "sha256-9x/EnFCWhGu1zlLLz6D084PduS9ReQqdeRMblmw0g/s=";
   };
 in
 buildPythonPackage {
@@ -24,7 +24,7 @@ buildPythonPackage {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit src;
-    hash = "sha256-CrMe5DuO9sQZZ50Hy+av4nF4gbOe296zSWJfJ8th7zs=";
+    hash = "sha256-Bz4HfpC+qNWWV3KgLW8L+4d5odmbYNRvdMjdMBy6qIQ=";
   };
 
   build-system = [
