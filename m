From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] python3Packages.llama-cloud: 2.19.0 -> 2.20.0
Date: Fri, 27 Nov 2026 00:39:22 +0000
Message-ID: <593924.patch.5bafd178da58@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924/commits/5bafd178da58fcdfaea50799b7cf4a2066478634
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-cloud/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cloud/default.nix b/pkgs/development/python-modules/llama-cloud/default.nix
index 8a272d57dedd..4dd3109ffb39 100644
--- a/pkgs/development/python-modules/llama-cloud/default.nix
+++ b/pkgs/development/python-modules/llama-cloud/default.nix
@@ -25,13 +25,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-cloud";
-  version = "2.19.0";
+  version = "2.20.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_cloud";
     inherit (finalAttrs) version;
-    hash = "sha256-F82UVRHD9rwvZNc+xeoksx7X0kAbSQJqlNfQK5LF+/U=";
+    hash = "sha256-injbKXZKUMDvcph5YIBlSd8waJKhm7T2681cBI8iwYY=";
   };
 
   postPatch = ''
