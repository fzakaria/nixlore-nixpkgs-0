From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] python3Packages.wgpu: 0.31.0 -> 0.32.0
Date: Thu, 08 Oct 2026 05:40:37 +0000
Message-ID: <571616.patch.8db596ac045c@nixpkgs.nixlore.dev>
In-Reply-To: <571616@nixpkgs.nixlore.dev>
References: <571616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571616/commits/8db596ac045cb16fc763317279384f53f0adad9d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pygfx/wgpu-py/blob/v0.32.0/CHANGELOG.md
---
 pkgs/development/python-modules/wgpu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wgpu/default.nix b/pkgs/development/python-modules/wgpu/default.nix
index 64833153c0ec..cf1bb998a6c5 100644
--- a/pkgs/development/python-modules/wgpu/default.nix
+++ b/pkgs/development/python-modules/wgpu/default.nix
@@ -39,14 +39,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "wgpu";
-  version = "0.31.0";
+  version = "0.32.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "wgpu-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qy5tBlmA9mwEkk87WhIa5UxbXYNVFct6CrUWKm3Fy5s=";
+    hash = "sha256-YkzZ0ZTq+zJfCctRn9WtoBI6l36uPnMlc/wc+OSJ8jQ=";
   };
 
   postPatch =
