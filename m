From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aio-pika: 10.2.2 -> 10.2.3
Date: Wed, 11 Nov 2026 09:42:56 +0000
Message-ID: <586643.patch.2fe4155733ac@nixpkgs.nixlore.dev>
In-Reply-To: <586643@nixpkgs.nixlore.dev>
References: <586643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586643/commits/2fe4155733ac35af7395df438f6225bbdc89fcf0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mosquito/aio-pika/compare/10.2.2...10.2.3

Changelog: https://github.com/mosquito/aio-pika/blob/10.2.3/CHANGELOG.md
---
 pkgs/development/python-modules/aio-pika/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aio-pika/default.nix b/pkgs/development/python-modules/aio-pika/default.nix
index 3d5f939ad8b0..6a3e955956cd 100644
--- a/pkgs/development/python-modules/aio-pika/default.nix
+++ b/pkgs/development/python-modules/aio-pika/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aio-pika";
-  version = "10.2.2";
+  version = "10.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mosquito";
     repo = "aio-pika";
     tag = finalAttrs.version;
-    hash = "sha256-6SG2o9b1RQVAjbJedIgqxKVss2NSlUoQeIyvTborf5E=";
+    hash = "sha256-UGYyx6Uu1eLBWEIAzwsS3DvPpcJ5DHWaHKlNpr+qq+Q=";
   };
 
   postPatch = ''
