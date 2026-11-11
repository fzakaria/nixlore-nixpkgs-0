From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.knx-frontend: 2026.10.5.160528 -> 2026.11.8.11926
Date: Wed, 11 Nov 2026 10:23:53 +0000
Message-ID: <586667.patch.d8524549a5e8@nixpkgs.nixlore.dev>
In-Reply-To: <586667@nixpkgs.nixlore.dev>
References: <586667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586667/commits/d8524549a5e8f26a3f97ec01b319aa5271aad64b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/knx-frontend/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/knx-frontend/default.nix b/pkgs/development/python-modules/knx-frontend/default.nix
index aac9a28168eb..5a02f3fda6e4 100644
--- a/pkgs/development/python-modules/knx-frontend/default.nix
+++ b/pkgs/development/python-modules/knx-frontend/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "knx-frontend";
-  version = "2026.10.5.160528";
+  version = "2026.11.8.11926";
   pyproject = true;
 
   # TODO: source build, uses yarn.lock
   src = fetchPypi {
     pname = "knx_frontend";
     inherit (finalAttrs) version;
-    hash = "sha256-q1k8t9PzAvhqKmk7T0Lk/UMLkjxo4fLI22B2EsLhXIA=";
+    hash = "sha256-rl8Upk7fWNo3b8hE4SwSfGSTKHrC7i29oCSuAPYinUk=";
   };
 
   build-system = [ setuptools ];
