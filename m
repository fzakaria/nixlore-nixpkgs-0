From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] dogtail: 2.0.1 -> 2.1.2
Date: Fri, 27 Mar 2026 11:11:39 +0000
Message-ID: <504020.patch.2a2d7a2cd7c8@nixpkgs.nixlore.dev>
In-Reply-To: <504020@nixpkgs.nixlore.dev>
References: <504020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504020/commits/2a2d7a2cd7c831256ad7af0bcc6fa63f1180fad5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/dogtail/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dogtail/default.nix b/pkgs/development/python-modules/dogtail/default.nix
index fce3135eb89e..cb96ca7780e9 100644
--- a/pkgs/development/python-modules/dogtail/default.nix
+++ b/pkgs/development/python-modules/dogtail/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dogtail";
-  version = "2.0.1";
+  version = "2.1.2";
   pyproject = true;
 
   outputs = [
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "dogtail";
     repo = "dogtail";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+mtof4KFhybLjoQ2pMindZJt2rNxSbtgGl9wJQahMYI=";
+    hash = "sha256-G6JW3MSA3MLrG+i1ZVt5En4L4jM9ce9Y9qy8WYsGviY=";
   };
 
   patches = [ ./0001-nixos-support.patch ];
