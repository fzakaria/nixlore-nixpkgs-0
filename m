From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] python3Packages.roombapy: remove amqtt test dependency
Date: Sun, 05 Jul 2026 11:17:36 +0000
Message-ID: <538648.patch.64d17fbb7da9@nixpkgs.nixlore.dev>
In-Reply-To: <538648@nixpkgs.nixlore.dev>
References: <538648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538648/commits/64d17fbb7da9bfa0dd7e515766c59d717fafbc84
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have been removed and now it causes issues, because amqtt
fails to build.
---
 pkgs/development/python-modules/roombapy/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/roombapy/default.nix b/pkgs/development/python-modules/roombapy/default.nix
index 6f34f8375feb..5f3117a1d155 100644
--- a/pkgs/development/python-modules/roombapy/default.nix
+++ b/pkgs/development/python-modules/roombapy/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  amqtt,
   buildPythonPackage,
   click,
   fetchFromGitHub,
@@ -43,7 +42,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    amqtt
     pytest-asyncio
     pytestCheckHook
   ];
