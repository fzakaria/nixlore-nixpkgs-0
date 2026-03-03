From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.accuweather: add dependency on yarl
Date: Tue, 03 Mar 2026 04:06:42 +0000
Message-ID: <496080.patch.a7a578479a68@nixpkgs.nixlore.dev>
In-Reply-To: <496080@nixpkgs.nixlore.dev>
References: <496080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496080/commits/a7a578479a680b2c026d8fb1f373be7a86912daa
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/accuweather/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/accuweather/default.nix b/pkgs/development/python-modules/accuweather/default.nix
index f8460f1b59de..91318f108b18 100644
--- a/pkgs/development/python-modules/accuweather/default.nix
+++ b/pkgs/development/python-modules/accuweather/default.nix
@@ -10,6 +10,7 @@
   pytestCheckHook,
   setuptools,
   syrupy,
+  yarl,
 }:
 
 buildPythonPackage rec {
@@ -29,6 +30,7 @@ buildPythonPackage rec {
   dependencies = [
     aiohttp
     orjson
+    yarl
   ];
 
   nativeCheckInputs = [
