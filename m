From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pycrdt-websocket: 0.16.0 -> 0.16.1
Date: Thu, 07 May 2026 23:16:22 +0000
Message-ID: <517846.patch.4203ab71e0c0@nixpkgs.nixlore.dev>
In-Reply-To: <517846@nixpkgs.nixlore.dev>
References: <517846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517846/commits/4203ab71e0c07f463a5e66e67100a841743e01df
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/y-crdt/pycrdt-websocket/compare/0.16.0...0.16.1

Changelog: https://github.com/jupyter-server/pycrdt-websocket/blob/0.16.1/CHANGELOG.md
---
 .../python-modules/pycrdt-websocket/default.nix            | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index 01f4e693bb39..54874f82a9c2 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycrdt-websocket";
-  version = "0.16.0";
+  version = "0.16.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,14 +35,11 @@ buildPythonPackage (finalAttrs: {
     owner = "y-crdt";
     repo = "pycrdt-websocket";
     tag = finalAttrs.version;
-    hash = "sha256-Qux8IxJR1nGbdpGz7RZBKJjYN0qfwfEpd2UDlduOna0=";
+    hash = "sha256-OZ3LaXFwZY0gcLVHSkNKRrFZuCbggD9EeQNXYIVOSZ0=";
   };
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "pycrdt"
-  ];
   dependencies = [
     anyio
     pycrdt
