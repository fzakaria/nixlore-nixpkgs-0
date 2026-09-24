From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] openvino-tokenizers: 2026.3.1.0 -> 2026.4.0.0
Date: Thu, 24 Sep 2026 12:11:51 +0000
Message-ID: <566491.patch.e8fbae8eb474@nixpkgs.nixlore.dev>
In-Reply-To: <566491@nixpkgs.nixlore.dev>
References: <566491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566491/commits/e8fbae8eb474907dea9e9d1adf7973d03cbfaec0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino_tokenizers/releases/tag/2026.4.0.0
---
 pkgs/by-name/op/openvino-tokenizers/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openvino-tokenizers/package.nix b/pkgs/by-name/op/openvino-tokenizers/package.nix
index ed5ed1b7dd8e..9d5eca73ff96 100644
--- a/pkgs/by-name/op/openvino-tokenizers/package.nix
+++ b/pkgs/by-name/op/openvino-tokenizers/package.nix
@@ -17,7 +17,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino-tokenizers";
-  version = "2026.3.1.0";
+  version = "2026.4.0.0";
 
   __structuredAttrs = true;
 
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "openvinotoolkit";
       repo = "openvino_tokenizers";
       tag = finalAttrs.version;
-      hash = "sha256-vaNL/M6PaIi63Pty6b7SvZyQxHwg9jKejzLLvY8grCc=";
+      hash = "sha256-M+HPqxwCZCBxSmpcnaIPBtEniRD9H1lCFgOrqH/eAFQ=";
     };
 
   nativeBuildInputs = [
