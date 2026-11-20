From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdown: 6.4.1 -> 6.5.2
Date: Fri, 20 Nov 2026 08:39:50 +0000
Message-ID: <590770.patch.60cbc77a20f4@nixpkgs.nixlore.dev>
In-Reply-To: <590770@nixpkgs.nixlore.dev>
References: <590770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590770/commits/60cbc77a20f45aec5b3b52fa8eb5a966e9f6dce9
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wkentaro/gdown/releases/tag/v6.5.2
---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index d91f4d70756a..55cfc8749159 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gdown";
-  version = "6.4.1";
+  version = "6.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dGTS/bMbrpfK7ID+K1vI6IQA2Ip1n8Vqw3IbytLlKb4=";
+    hash = "sha256-03Lufhn7Uh7M3D+px3s4zgWR2GuD7bexUYNUF6/rFi8=";
   };
 
   build-system = [
