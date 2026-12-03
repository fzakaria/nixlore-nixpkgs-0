From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.knx-frontend: 2026.11.8.11926 -> 2026.12.3.95500
Date: Thu, 03 Dec 2026 01:25:11 +0000
Message-ID: <596878.patch.1c6f6f636f04@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/1c6f6f636f0464182c4f60a2545486d6c68fac43
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/XKNX/knx-frontend/releases/tag/2026.12.3.95500
---
 pkgs/development/python-modules/knx-frontend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knx-frontend/default.nix b/pkgs/development/python-modules/knx-frontend/default.nix
index 5a02f3fda6e4..6f49b38e28e1 100644
--- a/pkgs/development/python-modules/knx-frontend/default.nix
+++ b/pkgs/development/python-modules/knx-frontend/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knx-frontend";
-  version = "2026.11.8.11926";
+  version = "2026.12.3.95500";
   pyproject = true;
 
   # TODO: source build, uses yarn.lock
   src = fetchPypi {
     pname = "knx_frontend";
     inherit (finalAttrs) version;
-    hash = "sha256-rl8Upk7fWNo3b8hE4SwSfGSTKHrC7i29oCSuAPYinUk=";
+    hash = "sha256-zFvu7fIc8miwxpiXF+6xmp+ni4I4m4hFv7ZTp2saJTw=";
   };
 
   build-system = [ setuptools ];
