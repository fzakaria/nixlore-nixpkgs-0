From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiopnsense: add yarl
Date: Wed, 02 Dec 2026 12:40:05 +0000
Message-ID: <596585.patch.3add18e466a2@nixpkgs.nixlore.dev>
In-Reply-To: <596585@nixpkgs.nixlore.dev>
References: <596585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596585/commits/3add18e466a2c8f0def135537a5dc2292f98bba4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiopnsense/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/aiopnsense/default.nix b/pkgs/development/python-modules/aiopnsense/default.nix
index e4f5ee5decf2..ddee1ac34767 100644
--- a/pkgs/development/python-modules/aiopnsense/default.nix
+++ b/pkgs/development/python-modules/aiopnsense/default.nix
@@ -11,6 +11,7 @@
   python-dateutil,
   pythonOlder,
   setuptools,
+  yarl,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -33,6 +34,7 @@ buildPythonPackage (finalAttrs: {
     aiohttp
     awesomeversion
     python-dateutil
+    yarl
   ];
 
   nativeCheckInputs = [
