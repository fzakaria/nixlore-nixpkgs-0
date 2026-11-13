From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amqp: 5.4.1 -> 5.4.2
Date: Fri, 13 Nov 2026 21:20:35 +0000
Message-ID: <587846.patch.5eff8e4fcb03@nixpkgs.nixlore.dev>
In-Reply-To: <587846@nixpkgs.nixlore.dev>
References: <587846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587846/commits/5eff8e4fcb0331be6b3419e48f5c883e3568efe1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/celery/py-amqp/releases/tag/v5.4.2
---
 pkgs/development/python-modules/amqp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/amqp/default.nix b/pkgs/development/python-modules/amqp/default.nix
index 0a771c4f0991..a970610180eb 100644
--- a/pkgs/development/python-modules/amqp/default.nix
+++ b/pkgs/development/python-modules/amqp/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "amqp";
-  version = "5.4.1";
+  version = "5.4.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-eanAq3DnF0VmfxJ/+AZmiUpzTCYja28zFJyWSwlvCyA=";
+    hash = "sha256-k2JmDEoxFQzxjnjK4s6Koekp/GxnOeafbdXb6pw+3II=";
   };
 
   build-system = [ setuptools ];
