From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amqp: 5.4.1 -> 5.4.2
Date: Thu, 05 Nov 2026 16:15:16 +0000
Message-ID: <583674.patch.5ad739fc1686@nixpkgs.nixlore.dev>
In-Reply-To: <583674@nixpkgs.nixlore.dev>
References: <583674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583674/commits/5ad739fc168676c999caa8bb3cefe1e7287a23ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
