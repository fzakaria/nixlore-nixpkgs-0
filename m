From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvino-tokenizers: 2026.2.1.0 -> 2026.3.0.0
Date: Tue, 04 Aug 2026 16:17:46 +0000
Message-ID: <549199.patch.82a94a2e64ea@nixpkgs.nixlore.dev>
In-Reply-To: <549199@nixpkgs.nixlore.dev>
References: <549199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549199/commits/82a94a2e64ea39f16ba3f493ec57cbfdd798a961
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.3.0.0
---
 pkgs/by-name/op/openvino-tokenizers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
index 2ad405fa36df..00e3d36ed23e 100644
--- a/pkgs/by-name/op/openvino-tokenizers/package.nix
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -17,7 +17,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-tokenizers";
-  version = "2026.2.1.0";
+  version = "2026.3.0.0";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino_tokenizers";
       tag = finalAttrs.version;
-      hash = "sha256-K0Zdo9er+s9/PWvBmVJTsWOSgzzZ5De7sRLMNEpxf/U=";
+      hash = "sha256-Fb+AWG3l4HfC71E0YCcxnV/E7wCVVTCc55gPIix6wI4=";
     };
 
   nativeBuildInputs = [
