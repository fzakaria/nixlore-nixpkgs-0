From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sendspin: 7.4.0 -> 7.5.0
Date: Sat, 08 Aug 2026 00:17:34 +0000
Message-ID: <550349.patch.60e04829f8fc@nixpkgs.nixlore.dev>
In-Reply-To: <550349@nixpkgs.nixlore.dev>
References: <550349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550349/commits/60e04829f8fc0173297bcd89b097b46a991f7eb4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Sendspin/sendspin-cli/releases/tag/7.5.0
---
 pkgs/development/python-modules/sendspin/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sendspin/default.nix b/pkgs/development/python-modules/sendspin/default.nix
index 9a05c54cd0ee..4ef44584596a 100644
--- a/pkgs/development/python-modules/sendspin/default.nix
+++ b/pkgs/development/python-modules/sendspin/default.nix
@@ -16,18 +16,19 @@
   rich,
   setuptools,
   sounddevice,
+  textual-image,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sendspin";
-  version = "7.4.0";
+  version = "7.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Sendspin";
     repo = "sendspin-cli";
     tag = finalAttrs.version;
-    hash = "sha256-B375jsOik0IdLtozH3t3hZKqoO+dtqkzX2bk5YuoO9Y=";
+    hash = "sha256-Oux9hEtN5AiPf3gAqXGVinDfDIuNVugchUNuLMfMoYc=";
   };
 
   nativeBuildInputs = [
@@ -46,6 +47,7 @@ buildPythonPackage (finalAttrs: {
     readchar
     rich
     sounddevice
+    textual-image
   ]
   ++ aiosendspin.optional-dependencies.server;
 
