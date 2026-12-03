From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nextdns: 5.2.0 -> 5.3.0
Date: Thu, 03 Dec 2026 08:54:07 +0000
Message-ID: <596994.patch.51c658bf6031@nixpkgs.nixlore.dev>
In-Reply-To: <596994@nixpkgs.nixlore.dev>
References: <596994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596994/commits/51c658bf603166660c31aa7a0f7549deef62d84f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bieniu/nextdns/compare/5.2.0...5.3.0

Changelog: https://github.com/bieniu/nextdns/releases/tag/5.3.0
---
 pkgs/development/python-modules/nextdns/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nextdns/default.nix b/pkgs/development/python-modules/nextdns/default.nix
index 8e43f9f3312b..d2bc5ef1921c 100644
--- a/pkgs/development/python-modules/nextdns/default.nix
+++ b/pkgs/development/python-modules/nextdns/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nextdns";
-  version = "5.2.0";
+  version = "5.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bieniu";
     repo = "nextdns";
     tag = finalAttrs.version;
-    hash = "sha256-Z/t2bqiDOfl6QbKAUPUEawNDB9de9hbkzWbDvhTL1T4=";
+    hash = "sha256-vw2dO2ImReTQeXozODBv9j5Rh+s9NC8i2d4Lpksh0cM=";
   };
 
   build-system = [ setuptools ];
