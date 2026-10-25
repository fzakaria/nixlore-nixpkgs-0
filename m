From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.peblar: fix build
Date: Sun, 25 Oct 2026 21:50:24 +0000
Message-ID: <578988.patch.2b1bd67b0e9e@nixpkgs.nixlore.dev>
In-Reply-To: <578988@nixpkgs.nixlore.dev>
References: <578988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578988/commits/2b1bd67b0e9e4d1d0597aff7a92301a505ad9407
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/peblar/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/peblar/default.nix b/pkgs/development/python-modules/peblar/default.nix
index 07a1dbdcf246..00f53415f97d 100644
--- a/pkgs/development/python-modules/peblar/default.nix
+++ b/pkgs/development/python-modules/peblar/default.nix
@@ -4,6 +4,7 @@
   aioresponses,
   awesomeversion,
   buildPythonPackage,
+  click,
   fetchFromGitHub,
   mashumaro,
   orjson,
@@ -59,6 +60,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     aioresponses
+    click
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
