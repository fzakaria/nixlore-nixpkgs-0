From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cloud: 2.18.0 -> 2.19.0
Date: Wed, 28 Oct 2026 06:39:55 +0000
Message-ID: <579942.patch.ff0b5d79e9da@nixpkgs.nixlore.dev>
In-Reply-To: <579942@nixpkgs.nixlore.dev>
References: <579942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579942/commits/ff0b5d79e9da28382b579ba2b8e1c8c96892c71b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud/default.nix b/pkgs/development/python-modules/llama-cloud/default.nix
index 449c6e9fe3d2..8a272d57dedd 100644
--- a/pkgs/development/python-modules/llama-cloud/default.nix
+++ b/pkgs/development/python-modules/llama-cloud/default.nix
@@ -25,13 +25,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-cloud";
-  version = "2.18.0";
+  version = "2.19.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_cloud";
     inherit (finalAttrs) version;
-    hash = "sha256-CSWYSj3cZyQisXOmuKFMVXsau4+lHVJ562I94kOIAA0=";
+    hash = "sha256-F82UVRHD9rwvZNc+xeoksx7X0kAbSQJqlNfQK5LF+/U=";
   };
 
   postPatch = ''
