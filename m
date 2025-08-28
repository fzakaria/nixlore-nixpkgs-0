From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pytransportnswv2: add httpx
Date: Thu, 28 Aug 2025 10:01:52 +0000
Message-ID: <437863.patch.14628f2e1509@nixpkgs.nixlore.dev>
In-Reply-To: <437863@nixpkgs.nixlore.dev>
References: <437863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437863/commits/14628f2e1509dc49ea9d12e9f4279c5a4ca39d81
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytransportnswv2/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pytransportnswv2/default.nix b/pkgs/development/python-modules/pytransportnswv2/default.nix
index 83e7b8452d2a..201e2dc259b1 100644
--- a/pkgs/development/python-modules/pytransportnswv2/default.nix
+++ b/pkgs/development/python-modules/pytransportnswv2/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   gtfs-realtime-bindings,
+  httpx,
   pythonOlder,
   requests,
   setuptools,
@@ -25,6 +26,7 @@ buildPythonPackage rec {
 
   dependencies = [
     gtfs-realtime-bindings
+    httpx
     requests
   ];
 
