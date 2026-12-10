From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.a2a-sdk: 1.4.0 -> 1.4.1
Date: Thu, 10 Dec 2026 08:01:59 +0000
Message-ID: <600223.patch.2cbfb57c2f25@nixpkgs.nixlore.dev>
In-Reply-To: <600223@nixpkgs.nixlore.dev>
References: <600223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600223/commits/2cbfb57c2f25a5267848a4bb9cbd2bb107297145
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/a2aproject/a2a-python/compare/v1.4.0...v1.4.1

Changelog: https://github.com/a2aproject/a2a-python/blob/v1.4.1/CHANGELOG.md
---
 pkgs/development/python-modules/a2a-sdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/a2a-sdk/default.nix b/pkgs/development/python-modules/a2a-sdk/default.nix
index 6349ad7c99b1..ed669e9d0f17 100644
--- a/pkgs/development/python-modules/a2a-sdk/default.nix
+++ b/pkgs/development/python-modules/a2a-sdk/default.nix
@@ -38,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "a2a-sdk";
-  version = "1.4.0";
+  version = "1.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "a2aproject";
     repo = "a2a-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iNjUbnjLPORoXTg/PwrjyC5oNrdrDU0AB0+u2jkY2dI=";
+    hash = "sha256-Z2Q1QXdtq2jee9URrPNc1lk9aNCEsBIvhUdw3P3W6yY=";
   };
 
   build-system = [
