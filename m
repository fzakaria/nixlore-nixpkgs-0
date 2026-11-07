From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycrdt-websocket: 0.16.6 -> 0.16.8
Date: Sat, 07 Nov 2026 12:43:48 +0000
Message-ID: <584464.patch.343e2e68def9@nixpkgs.nixlore.dev>
In-Reply-To: <584464@nixpkgs.nixlore.dev>
References: <584464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584464/commits/343e2e68def9fdbbdd72f8561abf16861e7e2691
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/y-crdt/pycrdt-websocket/compare/0.16.6...0.16.8

Changelog: https://github.com/jupyter-server/pycrdt-websocket/blob/0.16.8/CHANGELOG.md
---
 pkgs/development/python-modules/pycrdt-websocket/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycrdt-websocket/default.nix b/pkgs/development/python-modules/pycrdt-websocket/default.nix
index d8500eae464f..c087038436c2 100644
--- a/pkgs/development/python-modules/pycrdt-websocket/default.nix
+++ b/pkgs/development/python-modules/pycrdt-websocket/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycrdt-websocket";
-  version = "0.16.6";
+  version = "0.16.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "y-crdt";
     repo = "pycrdt-websocket";
     tag = finalAttrs.version;
-    hash = "sha256-k+0MuUhnKbzig8MrZmxHgTSuT3R4uh4DY+2CPmzf3bk=";
+    hash = "sha256-kovH35Ho3Rx4AymG7FXvBpKKgPM7LVL2YjkK3oNkgmU=";
   };
 
   build-system = [ hatchling ];
