From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.telethon: 1.40.0 -> 1.41.1
Date: Sun, 21 Sep 2025 13:14:46 +0000
Message-ID: <444957.patch.d04366ae4400@nixpkgs.nixlore.dev>
In-Reply-To: <444957@nixpkgs.nixlore.dev>
References: <444957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444957/commits/d04366ae440039a9db444925ab1468e64012f236
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/LonamiWebs/Telethon/compare/v1.40.0...v1.41.1

Changelog: https://github.com/LonamiWebs/Telethon/blob/v1.41.1/readthedocs/misc/changelog.rst
---
 pkgs/development/python-modules/telethon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/telethon/default.nix b/pkgs/development/python-modules/telethon/default.nix
index b48ef2157e4f..fb350cf4a0b5 100644
--- a/pkgs/development/python-modules/telethon/default.nix
+++ b/pkgs/development/python-modules/telethon/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "telethon";
-  version = "1.40.0";
+  version = "1.41.1";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "LonamiWebs";
     repo = "Telethon";
     tag = "v${version}";
-    hash = "sha256-y8nMh2dAy5ixATYGjH04FtfpvhO2HU5HRTXBr7Z+Dds=";
+    hash = "sha256-V38enxg1ZW1zd87xRLr0GHv+t1NK7fwDFxXDqPvCf2U=";
   };
 
   patches = [
