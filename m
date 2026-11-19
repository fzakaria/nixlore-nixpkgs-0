From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvino: 2026.4.0 -> 2026.4.1
Date: Thu, 19 Nov 2026 21:11:32 +0000
Message-ID: <590603.patch.0fa61c8ac354@nixpkgs.nixlore.dev>
In-Reply-To: <590603@nixpkgs.nixlore.dev>
References: <590603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590603/commits/0fa61c8ac35422d0c7d0aeaf56733a4e2f74dfe6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino/releases/tag/2026.4.1
---
 pkgs/by-name/op/openvino/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index ac8ec9a4b6c5..e1cdf9aa35a3 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -55,14 +55,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino";
-  version = "2026.4.0";
+  version = "2026.4.1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-WIFbm2/lptoJGBVqpYM/qD9MHOTpayMT95fXOLmlfP4=";
+    hash = "sha256-C1qRg0GX+K5tUui66lvK9RzdInIJzXAKyvjkMyB5ce0=";
   };
 
   outputs = [
