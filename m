From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.libvalkey: 4.1.0 -> 4.2.1
Date: Sat, 21 Nov 2026 22:08:22 +0000
Message-ID: <591501.patch.b2745fbf686e@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/b2745fbf686e1d50e51d15b7fbe24e9d423a4e6f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/valkey-io/libvalkey-py/releases/tag/v4.2.1
---
 pkgs/development/python-modules/libvalkey/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/libvalkey/default.nix b/pkgs/development/python-modules/libvalkey/default.nix
index 20ccf0cbfa98..ec2c9a233742 100644
--- a/pkgs/development/python-modules/libvalkey/default.nix
+++ b/pkgs/development/python-modules/libvalkey/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "libvalkey";
-  version = "4.1.0";
+  version = "4.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     repo = "libvalkey-py";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-L8qbJxMbYL/0fujzm5aRQAD/gm8UO8USgiwsLeMs6Ag=";
+    hash = "sha256-stIm8+RN/qO2NB9QQg4jw6zMvpwGwg9DN5VKIoRzbrg=";
   };
 
   build-system = [ setuptools ];
