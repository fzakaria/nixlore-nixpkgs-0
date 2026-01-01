From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.marshmallow: 4.1.0 -> 4.1.2
Date: Thu, 01 Jan 2026 03:06:57 +0000
Message-ID: <475779.patch.851e2016fb4e@nixpkgs.nixlore.dev>
In-Reply-To: <475779@nixpkgs.nixlore.dev>
References: <475779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475779/commits/851e2016fb4e01ed25055143a6e5ef0a2896f404
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release notes: https://github.com/marshmallow-code/marshmallow/blob/4.1.2/CHANGELOG.rst
---
 pkgs/development/python-modules/marshmallow/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/marshmallow/default.nix b/pkgs/development/python-modules/marshmallow/default.nix
index a5aa9ee8713d..2b3d7b7deee8 100644
--- a/pkgs/development/python-modules/marshmallow/default.nix
+++ b/pkgs/development/python-modules/marshmallow/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "marshmallow";
-  version = "4.1.0";
+  version = "4.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "marshmallow-code";
     repo = "marshmallow";
     tag = version;
-    hash = "sha256-h1wkeJbJY/0K3Vpxz+Bc2/2PDWgOMqropG0XMBzAOq8=";
+    hash = "sha256-qEjq1tEWoYqlN7L/cECnpFGPinSdZXexJHZfXreLAZc=";
   };
 
   build-system = [ flit-core ];
