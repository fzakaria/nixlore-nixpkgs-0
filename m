From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] python3Packages.pydrawise: 2026.10.1 -> 2026.11.0
Date: Mon, 23 Nov 2026 23:07:35 +0000
Message-ID: <592317.patch.e54f939f66b2@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/e54f939f66b215d5a488739039192f9a6852b885
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/dknowles2/pydrawise/releases/tag/2026.11.0
---
 pkgs/development/python-modules/pydrawise/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydrawise/default.nix b/pkgs/development/python-modules/pydrawise/default.nix
index d1bb657b90b1..df1f8e35f76b 100644
--- a/pkgs/development/python-modules/pydrawise/default.nix
+++ b/pkgs/development/python-modules/pydrawise/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pydrawise";
-  version = "2026.10.1";
+  version = "2026.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pydrawise";
     tag = finalAttrs.version;
-    hash = "sha256-1Ips30vk+utFL2IOaXZ3ApbaCxscY41h2pBOenB5AWM=";
+    hash = "sha256-2XMmXabicMLe2IM8msTbnC6Erl8H700h55DBT1iKXjs=";
   };
 
   build-system = [
